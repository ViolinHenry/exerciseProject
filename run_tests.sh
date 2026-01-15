#!/bin/bash
set -e

# JUNIT_JAR="lib/junit-platform-console-standalone.jar"
# JUNIT_URL="https://repo1.maven.org/maven2/org/junit/platform/junit-platform-console-standalone/1.10.0/junit-platform-console-standalone-1.10.0.jar"

# if [ ! -f "$JUNIT_JAR" ]; then
#     echo "Downloading JUnit..."
#     mkdir -p lib
#     curl -L -o "$JUNIT_JAR" "$JUNIT_URL"
# fi

# Since I cannot guarantee curl/internet in all envs (though I have it now), 
# I will assume the user has to handle dependencies or use the script.
# But for now, I'll include the download logic.

mkdir -p lib
if [ ! -f "lib/junit-platform-console-standalone.jar" ]; then
    echo "Downloading JUnit Standalone Jar..."
    curl -L -o lib/junit-platform-console-standalone.jar https://repo1.maven.org/maven2/org/junit/platform/junit-platform-console-standalone/1.10.0/junit-platform-console-standalone-1.10.0.jar
fi

echo "Compiling sources..."
mkdir -p bin
# Compile all java files
find src -name "*.java" > sources.txt
find test -name "*.java" >> sources.txt

javac -d bin -cp lib/junit-platform-console-standalone.jar -sourcepath src/henry/exerciseCode:test @sources.txt
rm sources.txt

echo "Running tests..."
java -jar lib/junit-platform-console-standalone.jar -cp bin --scan-classpath
