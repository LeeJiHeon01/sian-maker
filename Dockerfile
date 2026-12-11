# Render deployment: serve the JSP prototypes on Tomcat 9 under /sian (same path as local Tomcat)
FROM tomcat:9.0-jdk17-temurin

# Drop Tomcat's sample apps
RUN rm -rf /usr/local/tomcat/webapps/*

# Prototype files -> /sian, plus a root page that redirects to the prototype list
COPY jsp /usr/local/tomcat/webapps/sian/jsp
COPY css /usr/local/tomcat/webapps/sian/css
COPY js /usr/local/tomcat/webapps/sian/js
COPY img /usr/local/tomcat/webapps/sian/img
COPY WEB-INF /usr/local/tomcat/webapps/sian/WEB-INF
COPY deploy/ROOT /usr/local/tomcat/webapps/ROOT

# Render passes the port in $PORT; Tomcat listens on 8080 by default
EXPOSE 8080
CMD ["sh", "-c", "sed -i \"s/port=\\\"8080\\\"/port=\\\"${PORT:-8080}\\\"/\" /usr/local/tomcat/conf/server.xml && catalina.sh run"]
