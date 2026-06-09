FROM tomcat:11-jdk17
COPY marathon.war /usr/local/tomcat/webapps/ROOT.war
EXPOSE 8080
CMD ["catalina.sh", "run"]
