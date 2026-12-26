FROM eclipse-temurin:21-jdk

RUN rm -rf /usr/local/tomcat/webapps/*

COPY target/products_api.war /usr/local/tomcat/webapps/ROOT.war

WORKDIR /usr/app/

ENTRYPOINT ["java", "-jar", "products_api.jar"]
CMD ["catalina.sh", "run"]
EXPOSE 8080
