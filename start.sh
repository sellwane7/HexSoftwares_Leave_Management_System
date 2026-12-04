#!/bin/bash
# Starts MySQL, a virtual screen, and noVNC, then runs the Swing app unchanged.
export DISPLAY=:1
PORT="${PORT:-6080}"
log() { echo "[$(date +%T)] $*"; }

# 1. MySQL (small memory footprint)
mkdir -p /var/run/mysqld && chown mysql:mysql /var/run/mysqld
if [ ! -d /var/lib/mysql/mysql ]; then
  log "Initialising MySQL data directory"
  mysqld --initialize-insecure --user=mysql
fi
mysqld --user=mysql --bind-address=127.0.0.1 --performance_schema=OFF \
       --innodb_buffer_pool_size=32M --max_connections=15 \
       --skip-log-bin --innodb_flush_log_at_trx_commit=2 &
until mysqladmin ping --silent 2>/dev/null; do sleep 1; done
log "MySQL is up"

# Match the credentials already written in DatabaseConnection.java, then load your SQL script
mysql -uroot -e "ALTER USER 'root'@'localhost' IDENTIFIED WITH mysql_native_password BY '12345678910'; FLUSH PRIVILEGES;"
mysql -uroot -p12345678910 < /app/database.sql 2>/dev/null
log "Database loaded"

# 2. Virtual screen, window manager, and browser access
Xvfb :1 -screen 0 1024x720x24 &
sleep 2
openbox &
x11vnc -display :1 -nopw -forever -shared -rfbport 5900 -localhost -quiet \
       -noxdamage -wait 50 -defer 50 &

# 3. The Java app (restarts if someone closes the window)
( while true; do
    log "Starting Java app"
    java -Xmx160m -Xss512k -XX:+UseSerialGC -XX:TieredStopAtLevel=1 \
         -cp /app/classes:/app/mysql-connector-j-9.0.0.jar Main
    log "Java app exited, restarting"
    sleep 1
  done ) &

# 4. A memory reading every minute, so the Render logs show what is happening
( while true; do
    sleep 60
    log "memory: $(free -m | awk 'NR==2{print $3 " MB used of " $2 " MB"}')"
  done ) &

# 5. Serve it over the web
exec websockify --web=/usr/share/novnc "$PORT" localhost:5900
