# ASSIGNMENT 7  
MAVEN BUILD & DEPLOY UTILITY

------------------------------------------------------------

## OBJECTIVE

Create a shell utility to manage build operations of a Maven-based
Java project, including:

- Generate build artifact
- Install artifact to local Maven repository
- Perform static code analysis
- Perform unit test analysis
- Deploy artifact to Tomcat web server

------------------------------------------------------------

## PROJECT DETAILS

Repository:
https://github.com/opstree/spring3hibernate.git

Build Tool:
Apache Maven

Artifact Type:
WAR file

------------------------------------------------------------

## PRE-REQUISITES

The following must be installed before running the script:

1. Java Development Kit (JDK)
   - Version: JDK 8
   - Verify:
     java -version

2. Apache Maven
   - Verify:
     mvn -version

3. Apache Tomcat
   - Version: Tomcat 8 or Tomcat 9
   - Installation Path (default):
     /opt/tomacat
   - Environment variable (optional):
     export TOMCAT_HOME=/opt/tomacat

4. Git
   - Verify:
     git --version

------------------------------------------------------------

## SCRIPT DETAILS

Script Name:
buildMaven.sh

Supported Flags:

-a    Generate artifact (WAR)
-i    Install artifact to local Maven repo
-s    Perform static code analysis
-t    Perform unit testing
-d    Deploy artifact to Tomcat

------------------------------------------------------------

## USAGE

./buildMaven.sh -a
./buildMaven.sh -i
./buildMaven.sh -s checkstyle
./buildMaven.sh -t surefire
./buildMaven.sh -d

------------------------------------------------------------

## STEP 1: GENERATE ARTIFACT

Command:
./buildMaven.sh -a

Output:
Building (skip tests)...
[INFO] BUILD SUCCESS
Artifact (if build succeeded) at ~/spring3hibernate/target/

Screenshot:
![Generate Artifact](screenshots/build-artifact.png)

------------------------------------------------------------

## STEP 2: INSTALL ARTIFACT TO LOCAL MAVEN REPOSITORY

Command:
./buildMaven.sh -i

Output:
Installing to local repo (skip tests)...
[INFO] BUILD SUCCESS
Installed to local repo (usually ~/.m2/repository)

Screenshot:
![Install Artifact](screenshots/install-artifact.png)

------------------------------------------------------------

## STEP 3: STATIC CODE ANALYSIS (CHECKSTYLE)

Command:
./buildMaven.sh -s checkstyle

Output:
Running Checkstyle report
[INFO] BUILD SUCCESS

Report Location:
~/spring3hibernate/target/site/checkstyle.html

Screenshot:
![Checkstyle Execution](screenshots/checkstyle-run.png)

Screenshot:
![Checkstyle Report](screenshots/checkstyle-report.png)

------------------------------------------------------------

## STEP 4: UNIT TEST EXECUTION

Command:
./buildMaven.sh -t surefire

Output:
Running unit tests
[INFO] Tests run: XX, Failures: 0, Errors: 0
[INFO] BUILD SUCCESS

Screenshot:
![Unit Tests](screenshots/unit-tests.png)

------------------------------------------------------------

## STEP 5: DEPLOY ARTIFACT TO TOMCAT

Command:
./buildMaven.sh -d

Output:
Copying WAR to Tomcat webapps directory
Restarting Tomcat
Deployment done

Access URL:
http://localhost:8080/spring3hibernate

Screenshot:
![Deploy Artifact](screenshots/deploy-war.png)

Screenshot:
![Application Running](screenshots/app-running.png)

------------------------------------------------------------

## SUMMARY

Operation                  Status
------------------------------------------------
Generate Artifact           Implemented
Install to Local Repo       Implemented
Static Analysis             Checkstyle
Unit Testing                Surefire
Deploy to Tomcat            Implemented

------------------------------------------------------------

## CONCLUSION

This utility simplifies the complete Maven build lifecycle by providing
a single command-based interface for building, testing, analyzing, and
deploying a Java web application.

------------------------------------------------------------

END OF ASSIGNMENT 7
