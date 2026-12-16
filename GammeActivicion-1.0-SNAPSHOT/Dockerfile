FROM tomcat:10.1-jdk21-temurin

RUN rm -rf /usr/local/tomcat/webapps/ROOT

COPY GammeActivicion-1.0-SNAPSHOT/ /usr/local/tomcat/webapps/ROOT/

RUN sed -i 's/port="8080"/port="${http.port}"/' /usr/local/tomcat/conf/server.xml

EXPOSE 8080
CMD ["sh", "-c", "CATALINA_OPTS=\"-Dhttp.port=${PORT:-8080}\" catalina.sh run"]
