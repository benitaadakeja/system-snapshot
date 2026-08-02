# 🖥️ System Snapshot Tool

A simple Bash script that creates a compressed backup of any directory and logs the operation.

## Features

- Accepts a directory path from the user
- Checks whether the directory exists
- Displays disk usage
- Creates a timestamped `.tar.gz` backup
- Shows the first three items in the directory
- Logs successful backup operations

## Technologies

- Bash
- Linux
- tar
- awk

## Project Structure

```
system-snapshot/
├── backups/
├── logs/
├── sys_snapshot.sh
├── .gitignore
└── README.md
```

## How to Run

Make the script executable:

```bash
chmod +x sys_snapshot.sh
```

Run the script:

```bash
./sys_snapshot.sh
```

Enter the full path of the directory you want to back up when prompted.

## Example

```
Welcome to Snapshot tool!

Please enter the full path to the directory you want to backup

/home/benita/Documents

Directory Found. Proceeding....

Disk usage:
/home/benita/Documents

Creating archive...

Snapshot successful!
```

## Skills Demonstrated

- Bash scripting
- Linux commands
- File compression
- Conditional logic
- Functions
- Loops
- Logging
- User input
