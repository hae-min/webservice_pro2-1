# 1단계: Maven으로 빌드
FROM maven:3.8.8-openjdk-17 AS build
WORKDIR /app
COPY . .
RUN mvn -e -X clean package -DskipTests

# 2단계: Tomcat 슬림 이미지 사용
FROM tomcat:9.0-jdk17-temurin
COPY --from=build /app/target/*.war /usr/local/tomcat/webapps/ROOT.war

