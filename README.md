# Automated Linux User Provisioning System

## Description

The **Automated Linux User Provisioning System** is a Bash scripting project that automates Linux user management tasks. It reads user information from a CSV file, creates user accounts, assigns them to groups, sets appropriate permissions, generates execution reports, maintains activity logs, and supports backup of important files. The project also demonstrates task automation using Cron, allowing user provisioning to run automatically at scheduled intervals without manual intervention.

## Features

* Automatically creates Linux user accounts from a CSV file.
* Assigns users to specified groups.
* Sets user permissions.
* Checks whether a user already exists to avoid duplicate account creation.
* Generates timestamped reports for every execution.
* Maintains activity logs.
* Supports backup of important project files.
* Automates execution using Cron jobs.
* Built using Bash scripting and standard Linux administration commands.

## Technologies Used

* Bash Scripting
* Linux (Ubuntu)
* Cron (Task Scheduler)
* Git & GitHub

## Project Structure

```text
user-provisioning/
├── user_mgmnt.sh      # Main Bash script
├── users.csv          # Input file containing user details
├── reports/           # Generated execution reports
├── logs/              # Activity logs
└── backup/            # Backup files
```

## How to Run

1. Clone the repository.
2. Make the script executable:

   ```bash
   chmod +x user_mgmnt.sh
   ```
3. Execute the script:

   ```bash
   ./user_mgmnt.sh
   ```
4. (Optional) Schedule automatic execution using Cron:

   ```bash
   */2 * * * * /home/ubuntu/user-provisioning/user_mgmnt.sh
   ```
## Learning Outcomes

This project demonstrates practical Linux system administration skills, Bash scripting, process automation, task scheduling with Cron, logging, reporting, backup management, and version control using Git and GitHub.

