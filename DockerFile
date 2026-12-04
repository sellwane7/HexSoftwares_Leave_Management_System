FROM ubuntu:24.04
ENV DEBIAN_FRONTEND=noninteractive

RUN apt-get update && apt-get install -y --no-install-recommends \
      openjdk-17-jdk mysql-server xvfb x11vnc novnc websockify openbox \
      fonts-dejavu curl ca-certificates \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /app
COPY . /app/repo

# Your code is used exactly as it is. This only copies it into one place
# and handles the login file and SQL script whichever way they are named.
RUN cd /app/repo \
 && mkdir -p /app/src \
 && cp *.java /app/src/ \
 && if [ -f LoginPage.java ]; then cp LoginPage.java /app/src/LoginPage.java; \
    elif [ -f src/LoginPage.java ]; then cp src/LoginPage.java /app/src/LoginPage.java; \
    elif [ -f src ]; then cp src /app/src/LoginPage.java; fi \
 && if [ -f database.sql ]; then cp database.sql /app/database.sql; else cp Database /app/database.sql; fi \
 && curl -fsSL -o /app/mysql-connector-j-9.0.0.jar \
      https://repo1.maven.org/maven2/com/mysql/mysql-connector-j/9.0.0/mysql-connector-j-9.0.0.jar \
 && mkdir -p /app/classes \
 && javac -cp /app/mysql-connector-j-9.0.0.jar -d /app/classes /app/src/*.java

COPY start.sh /app/start.sh
RUN sed -i 's/\r$//' /app/start.sh \
 && chmod +x /app/start.sh \
 && printf '<meta http-equiv="refresh" content="0;url=vnc.html?autoconnect=true&resize=scale">' > /usr/share/novnc/index.html

EXPOSE 6080
CMD ["/app/start.sh"]
