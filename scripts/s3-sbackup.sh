
#!/bin/bash

# Stop if any command fails
set -e

# Source folder
SOURCE="/opt/backup-data"

# S3 destination
DESTINATION="s3://dimple-aws-backup-project/backup/"

# Upload files to S3
aws s3 sync "$SOURCE" "$DESTINATION"

echo "Backup completed successfully!"
