# Secure Cloud Storage & Automated Backup Using AWS

## Project Overview

This project demonstrates how to securely back up files from an Ubuntu EC2 instance to an Amazon S3 bucket using AWS services and Linux automation.

The backup process is automated using a Bash script and Linux Crontab, which runs daily at 1:00 AM IST.

The project also includes IAM role-based access control, an S3 VPC Gateway Endpoint, and a restore process to recover backed-up files.

## Project Objectives

- Automate file backups from EC2 to Amazon S3.
- Secure AWS access using IAM roles and policies.
- Configure private S3 storage.
- Use AWS CLI for file synchronization.
- Schedule automatic backups using Linux Crontab.
- Restore files from S3 to an EC2 instance.
## AWS Services & Technologies Used

| Service / Tool | Purpose |
|---|---|
| Amazon EC2 | Hosts the Ubuntu Linux server |
| Amazon S3 | Stores backup files securely |
| Amazon VPC | Provides isolated network infrastructure |
| IAM Role & Policy | Controls EC2 access to S3 |
| S3 Gateway Endpoint | Enables private connectivity to S3 from the VPC |
| AWS CLI | Transfers files between EC2 and S3 |
| Linux Ubuntu | Server operating system |
| Bash Scripting | Automates the backup process |
| Crontab | Schedules daily automatic backups |

## Project Architecture

1. An Ubuntu EC2 instance runs inside a custom VPC.
2. Important files are stored in `/opt/backup-data/`.
3. An IAM role grants the EC2 instance permission to access the S3 bucket.
4. An S3 Gateway Endpoint provides private connectivity to S3.
5. A Bash script uses AWS CLI `aws s3 sync` to upload files.
6. Linux Crontab executes the backup script every day at 1:00 AM IST.
7. Files can be restored from S3 to `/opt/restore-data/`.
   ![AWS Project Architecture](screenshorts/image.png)

## Implementation Steps

### 1. VPC Configuration
- Created a custom VPC named `backup-project-vpc`.
- Configured public and private subnets.
- Created and attached an Internet Gateway.
- Configured the public route table.

### 2. EC2 Configuration
- Launched an Ubuntu 24.04 EC2 instance.
- Configured SSH access through a security group.
- Installed and configured AWS CLI.

### 3. S3 Configuration
- Created a private S3 bucket.
- Enabled Block Public Access.
- Enabled server-side encryption using SSE-S3.

### 4. IAM Configuration
- Created a custom IAM policy with restricted S3 permissions.
- Created an EC2 IAM role.
- Attached the role to the EC2 instance.
- Verified access using AWS STS and AWS CLI.

### 5. VPC Gateway Endpoint
- Created an S3 Gateway Endpoint.
- Associated it with the VPC route table.
- Verified EC2 access to S3.

### 6. Backup Automation
- Created a Bash script at `/usr/local/bin/s3-backup.sh`.
- Used `aws s3 sync` to upload files.
- Configured Linux Crontab to run the script daily at 1:00 AM IST.

### 7. Restore Testing
- Restored backup files from S3 to `/opt/restore-data/`.
- Verified the restored files and their contents.

  ## Testing & Verification

The following tests were performed successfully:

- [x] Verified EC2 IAM role using `aws sts get-caller-identity`.
- [x] Listed the S3 bucket using AWS CLI.
- [x] Uploaded backup files from EC2 to S3.
- [x] Modified a source file and verified synchronization.
- [x] Restored files from S3 to the EC2 instance.
- [x] Verified restored file contents.
- [x] Tested automatic execution using Linux Crontab.
- [x] Verified Cron execution through log output.

## Backup Script

The backup script uses AWS CLI synchronization:

```bash
#!/bin/bash
set -e

SOURCE="/opt/backup-data"
DESTINATION="s3://dimple-aws-backup-project/backup/"

aws s3 sync "$SOURCE" "$DESTINATION"

echo "Backup completed successfully!"
```

## Cron Schedule

```cron
CRON_TZ=Asia/Kolkata
0 1 * * * /usr/local/bin/s3-backup.sh >> /var/log/s3-backup.log 2>&1
```
## Project Screenshots

### 1. AWS VPC Configuration
![VPC Configuration](screenshorts/Screenshot%202026-12-06%20151349.png)

### 2. EC2 Instance
![EC2 Instance](screenshorts/Screenshot%202026-12-06%20151419.png)

### 3. S3 Bucket
![S3 Bucket](screenshorts/Screenshot%202026-12-06%20151513.png)

### 4. IAM Configuration
![IAM Configuration](screenshorts/Screenshot%202026-12-06%20151624.png)

### 5. Backup Automation
![Backup Automation](screenshorts/Screenshot%202026-12-06%20151850.png)

### 6. Backup Verification
![Backup Verification](screenshorts/Screenshot%202026-12-06%20152343.png)
