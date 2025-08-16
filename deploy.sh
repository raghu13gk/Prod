#!/bin/bash

# Default values
JAR_NAME=${1:-"hotel_email-0.0.1-SNAPSHOT.jar"}
LOG_FILE=${2:-"output.log"}
APP_PORT=8096
JAVA_OPTS="-Dspring.cloud.consul.host=13.203.32.27 -Dspring.cloud.consul.port=8500 -Dserver.port=$APP_PORT"



echo "===== Spring $JAR_NAME Script ====="
echo "JAR Name: $JAR_NAME"
echo "Log File: $LOG_FILE"
echo "Application Port: $APP_PORT"

# Step 1: Git pull to update code
echo "[1/4] Pulling latest code from git repository..."
git pull
if [ $? -ne 0 ]; then
    echo "ERROR: Git pull failed. Please check your git repository."
    exit 1
fi
echo "Git pull completed successfully."

# Step 2: Build with Maven Wrapper
echo "[2/4] Building application with Maven Wrapper..."
# Check if Maven Wrapper exists
chmod +x gradlew
./gradlew build
if [ $? -ne 0 ]; then
    echo "ERROR: Gradle build failed."
    exit 1
fi
echo "Gradle build completed successfully."

# Step 3: Stop any process running on port - FIXED VERSION WITHOUT NETSTAT
echo "[3/4] Stopping any existing service on port $APP_PORT..."
PID=$(lsof -ti:$APP_PORT 2>/dev/null)

if [ -n "$PID" ]; then
    echo "Found process with PID $PID running on port $APP_PORT"
    kill -15 $PID
    sleep 5

    # Check if process is still running and force kill if necessary
    if ps -p $PID > /dev/null; then
        echo "Process still running. Force killing process..."
        kill -9 $PID
        sleep 2
    fi
    echo "Process stopped successfully."
else
    echo "No process found running on port $APP_PORT."
fi

sleep 5

lsof -i tcp:$APP_PORT

# Step 4: Start the new application in background
echo "[4/4] Starting  application..."

# Use JAR from target directory
nohup java -jar $JAVA_OPTS build/libs/$JAR_NAME > $LOG_FILE 2>&1 &


NEW_PID=$!
echo "Application started with PID: $NEW_PID"

# Verify the application started successfully
sleep 10
if ps -p $NEW_PID > /dev/null; then
    echo "Application started successfully."

    # Check if port is being used (using only lsof)
    if lsof -i:$APP_PORT -P -n | grep LISTEN > /dev/null; then
        echo "Application is listening on port $APP_PORT"
        echo "Deployment completed successfully!"
    else
        echo "WARNING: Application is running but not listening on port $APP_PORT"
        echo "Check $LOG_FILE for details."
    fi
else
    echo "ERROR: Application failed to start. Check $LOG_FILE for details."
    exit 1
fi

# Print log file location for troubleshooting
echo ""
echo "To view application logs: tail -f $LOG_FILE"
echo "To check application status: ps -p $NEW_PID"
