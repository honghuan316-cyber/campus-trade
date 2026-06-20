@REM ----------------------------------------------------------------------------
@REM Maven Wrapper startup script for Windows
@REM ----------------------------------------------------------------------------

@echo off
setlocal enabledelayedexpansion

set MAVEN_PROJECTBASEDIR=%CD%
set MAVEN_CMD_LINE_ARGS=%*

set "CLASSWORLDS_LAUNCHER=org.apache.maven.wrapper.MavenWrapperMain"

set "MAVEN_HOME=%~dp0%.."
set "WRAPPER_JAR=%~dp0%.mvn\wrapper\maven-wrapper.jar"

if not exist "%WRAPPER_JAR%" (
    echo Maven Wrapper JAR not found: %WRAPPER_JAR%
    exit /b 1
)

java -classpath "%WRAPPER_JAR%" %CLASSWORLDS_LAUNCHER% %MAVEN_CMD_LINE_ARGS%
