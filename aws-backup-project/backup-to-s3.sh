#!/bin/bash

SOURCE_DIR="/home/ec2-user/data"
BUCKET_NAME="my-backup-bucket-123"
TIMESTAMP=$(date +"%Y-%m-%d-%H-%M")

# Log file
LOG_FILE="logs/backup.log"

echo "Starting backup at $TIMESTAMP" >> $LOG_FILE

aws s3 sync $SOURCE_DIR s3://$BUCKET_NAME/backup-$TIMESTAMP --delete

if [ $? -eq 0 ]; then
    echo "Backup successful at $TIMESTAMP" >> $LOG_FILE
else
    echo "Backup FAILED at $TIMESTAMP" >> $LOG_FILE
fi
