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
