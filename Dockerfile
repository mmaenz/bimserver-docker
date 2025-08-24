FROM tomcat:9.0

RUN echo "Europe/Berlin" > /etc/timezone
RUN DEBIAN_FRONTEND=noninteractive dpkg-reconfigure -f noninteractive tzdata

RUN mkdir /var/www/localhost -p
RUN mkdir /var/bimserver/home -p

# Download BIMserver into /webapps for autodeploy

RUN wget https://github.com/opensourceBIM/BIMserver/releases/download/v1.5.188/bimserverwar-1.5.188.war \
	-O /var/www/localhost/bimserver.war

ENV CATALINA_OPTS="-Xms512M -Xmx8345M"
ENV CATALINA_HOME /usr/local/tomcat
ADD server.xml ${CATALINA_HOME}/conf/server.xml

RUN apt-get clean && rm -rf /var/lib/apt/lists/* /tmp/* /var/tmp/*

VOLUME /var/bimserver/home
EXPOSE 8080

# Command on startup
CMD ["catalina.sh", "run"]
