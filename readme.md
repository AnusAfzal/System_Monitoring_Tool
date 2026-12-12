# Linux System Monitoring Tool

A Linux Bash-based system monitoring application developed as a university group project. The tool provides a simple menu-driven interface to monitor important system resources, including CPU usage, RAM usage, disk space, running processes, and system uptime. It also allows users to generate a complete system monitoring report in a text file.

## Project Overview

The Linux System Monitoring Tool is designed to help users check their system's current performance and resource utilization through a command-line interface.

The application uses built-in Linux utilities and system files such as `/proc/stat` and `/proc/meminfo` to retrieve system information and display it in a readable format.

## Features

1. **CPU Usage Monitoring**
   - Measures CPU usage by comparing two CPU readings taken one second apart.
   - Calculates CPU utilization as a percentage.
   - Uses `/proc/stat` to retrieve CPU statistics.

2. **RAM Usage Monitoring**
   - Displays total, used, and available memory.
   - Shows memory information in human-readable format.
   - Calculates RAM usage percentage.
   - Uses `free -h` and `/proc/meminfo`.

3. **Disk Usage Monitoring**
   - Displays mounted filesystem information.
   - Shows total, used, and available disk space.
   - Displays disk utilization percentages.
   - Uses the `df -h` command.

4. **Running Processes Monitoring**
   - Displays the top 10 processes consuming the most CPU.
   - Shows process ID (PID), process name, CPU usage, and memory usage.
   - Uses `ps` and `head` commands.

5. **System Uptime**
   - Displays how long the Linux system has been running.
   - Shows the current system date and time.
   - Uses `uptime` and `date` commands.

6. **Complete System Report**
   - Generates a complete system monitoring report.
   - Includes CPU, RAM, disk, process, and uptime information.
   - Automatically creates a timestamped text file.
   - Saves the report in the current working directory.

## Technologies Used

- **Operating System:** Linux
- **Programming Language:** Bash Shell Scripting
- **System Files:** `/proc/stat`, `/proc/meminfo`
- **Linux Commands:** `free`, `df`, `ps`, `head`, `uptime`, `date`, `awk`, `sleep`
- **Text Editor:** Nano
- **Terminal:** Linux Terminal

## Project Requirements

- A Linux-based operating system.
- Bash shell.
- Standard Linux utilities.
- Access to `/proc` and `/sys` system directories.

## How to Run the Project

**Step 1: Create the project file**

Open your Linux terminal and execute:

```bash
nano system_monitor.sh
```

**Step 2: Add the source code**

Paste the complete Bash script into the file.

Save it using:

- Press `Ctrl + O`
- Press `Enter`
- Press `Ctrl + X`

**Step 3: Give execution permission**

```bash
chmod +x system_monitor.sh
```

**Step 4: Execute the program**

```bash
./system_monitor.sh
```

Alternatively:

```bash
bash system_monitor.sh
```

## Application Menu

After running the program, the following menu will appear:

```text
========================================
       LINUX SYSTEM MONITORING TOOL
========================================

1. CPU Usage Monitoring
2. RAM Usage Monitoring
3. Disk Usage Monitoring
4. Running Processes
5. System Uptime
6. Generate Complete Report
7. Exit

Enter your choice (1-7):
```

### Report Generation

When the user selects option 6, the application generates a report with a filename similar to:

```text
system_report_20261212_161200.txt
```

The report contains:

- CPU usage information
- RAM usage information
- Disk usage information
- Top running processes
- System uptime
- Current date and time

## Project Structure

```text
Linux-System-Monitoring-Tool/
│
├── system_monitor.sh
│
└── README.md
```

The generated system reports are saved in the same directory when option 6 is selected.

## Group Members

**Project Leader:**

| Name | Registration Number |
|---|---|
| Anus Afzal (Leader) | EB25210106018 |

**Group Members:**

| No. | Name | Registration Number |
|---|---|---|
| 1 | Anas Ahmed Khan | EB25210106017 |
| 2 | Syed Saim Hussain | EB25210106127 |
| 3 | Munawer Hussain | EB25210406100 |
| 4 | Muhammad Farjad | EB25210106066 |

## Learning Outcomes

Through this project, we gained practical experience in:

- Writing and executing Bash shell scripts.
- Understanding Linux system monitoring.
- Working with Linux system directories such as `/proc`.
- Using conditional statements and loops.
- Creating and using Bash functions.
- Working with Linux commands and command-line utilities.
- Performing arithmetic calculations in Bash.
- Redirecting command output into text files.
- Generating automated system reports.

## Conclusion

The Linux System Monitoring Tool provides a simple and efficient way to monitor essential Linux system resources through Bash scripting. It demonstrates the practical use of Linux commands, system information files, functions, loops, conditional statements, and file handling.

This project helped us understand how shell scripting can be used to automate system administration and monitoring tasks.

---

**Project Type:** University Group Project  
**Project Name:** Linux System Monitoring Tool  
**Language:** Bash Shell Scripting