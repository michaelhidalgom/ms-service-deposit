FROM openjdk:13
EXPOSE 8006
ADD ./target/ms-service-deposit-0.0.1-SNAPSHOT.jar   micro-deposit.jar
ENTRYPOINT ["java","-jar","-Dspring.profiles.active=prod","-Dspring.cloud.config.uri=http://3.239.13.161:8888","/micro-deposit.jar"]