#!/bin/bash

INPUT_FILE="users.csv"
REPORT_DIR="reports"
LOG_DIR="logs"
BACKUP_DIR="backup"

mkdir -p "$REPORT_DIR" "$LOG_DIR" "$BACKUP_DIR"

LOG_FILE="$LOG_DIR/activity.log"
REPORT="$REPORT_DIR/report_$(date +%F_%H-%M-%S).txt"

echo "====================================" > "$REPORT"
echo " USER PROVISIONING REPORT " >> "$REPORT"
echo " Date: $(date) " >> "$REPORT"
echo "====================================" >> "$REPORT"

echo "Provisioning started at $(date)" >> "$LOG_FILE"

# Check if input file exists
if [[ ! -f "$INPUT_FILE" ]]; then
    echo "ERROR: users.csv not found!" | tee -a "$LOG_FILE"
    exit 1
fi

while IFS=',' read -r username group description
do
    # Skip empty lines
    if [[ -z "$username" ]]; then
        continue
    fi

    echo "Processing user: $username"

    # Check if user already exists
    if id "$username" &>/dev/null; then
        echo "User $username already exists" | tee -a "$LOG_FILE"
        echo "SKIPPED: $username already exists" >> "$REPORT"
        continue
    fi

    # Create group if not exists
    if ! getent group "$group" &>/dev/null; then
        sudo groupadd "$group"
        echo "Group created: $group" >> "$LOG_FILE"
    fi

    # Create user with home directory and assign group
    sudo useradd -m -g "$group" -c "$description" "$username"

    # Set password (default example password)
    echo "$username:12345" | sudo chpasswd

    # Set permissions (secure home directory)
    sudo chmod 700 /home/"$username"

    echo "Created user: $username | Group: $group" | tee -a "$LOG_FILE"
    echo "$username | $group | CREATED" >> "$REPORT"

done < "$INPUT_FILE"

echo "Provisioning completed at $(date)" >> "$LOG_FILE"
echo "Report generated at $REPORT"
