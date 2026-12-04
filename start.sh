#!/bin/bash
# Starts MySQL, a virtual screen, and noVNC, then runs the Swing app unchanged.
export DISPLAY=:1
PORT="${PORT:-6080}"

# 1. MySQL (small memory footprint)
mkdir -p /var/run/mysqld && chown mysql:mysql /var/run/mysqld
if [ ! -d /var/lib/mysql/mysql ]; then
  mysqld --initialize-insecure --user=mysql
fi
mysqld --user=mysql --bind-address=127.0.0.1 --performance_schema=OFF \
       --innodb_buffer_pool_size=32M --max_connections=15 &
until mysqladmin ping --silent 2>/dev/null; do sleep 1; done

# Match the credentials already written in DatabaseConnection.java, then load your SQL script
mysql -uroot -e "ALTER USER 'root'@'localhost' IDENTIFIED WITH mysql_native_password BY '12345678910'; FLUSH PRIVILEGES;"
mysql -uroot -p12345678910 < /app/database.sql

# 2. Virtual screen, window manager, and browser access
Xvfb :1 -screen 0 1024x720x24 &
sleep 2
openbox &
x11vnc -display :1 -nopw -forever -shared -rfbport 5900 -localhost -quiet &

# 3. The Java app (restarts if someone closes the window)
( while true; do
    java -Xmx160m -cp /app/classes:/app/mysql-connector-j-9.0.0.jar Main
    sleep 1
  done ) &

# 4. Serve it over the web
exec websockify --web=/usr/share/novnc "$PORT" localhost:5900
