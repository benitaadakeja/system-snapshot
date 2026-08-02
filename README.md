# 🖥️ System Snapshot Tool

<img width="765" height="595" alt="bash-snapshot" src="https://github.com/user-attachments/assets/5b912827-6a34-4a14-99c9-b8b0c697a0aa" />

This project is a Bash-based system snapshot tool that automates directory backups and records backup activity. It was built to practice Linux administration and Bash scripting as part of my DevOps learning journey. 

## Features

- Accepts a directory path from the user
- Checks whether the directory exists
- Displays disk usage
- Creates a timestamped `.tar.gz` backup
- Shows the first three items in the directory
- Logs successful backup operations

## Technologies

- Bash
- Linux(Ubuntu/WSL)
- tar
- awk
- Git
- GitHub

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
- File compression with tar
- Directory validation
- Conditional logic
- Functions
- Loops
- Logging
- User input

## Future Improvements

- Accept directory as a command-line argument
- Automatically create backup and log directories if missing
- Delete backups older than a specified number of days
- Add colored terminal output
- Support excluding specific files or folders
