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
