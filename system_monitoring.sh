#!/bin/bash

# Linux System Monitoring Tool
# Group Project

# Color codes used to format terminal output.
GREEN='\033[0;32m'
BLUE='\033[0;34m'
RED='\033[0;31m'
YELLOW='\033[1;33m'
NC='\033[0m'

# Print a clear screen and application title.
header() {
    clear
    echo -e "${GREEN}========================================${NC}"
    echo -e "${BLUE}       LINUX SYSTEM MONITORING TOOL${NC}"
    echo -e "${GREEN}========================================${NC}"
}

# 1. CPU Monitoring: compare /proc/stat samples taken one second apart.
cpu_monitor() {
    echo -e "\n${YELLOW}CPU Usage:${NC}"

    # Read CPU time counters at the start of the measurement interval.
    if ! read -r u1 n1 s1 i1 w1 irq1 sirq1 st1 _ < /proc/stat; then
        echo "CPU usage unavailable: unable to read /proc/stat."
        return 1
    fi
    total1=$((u1+n1+s1+i1+w1+irq1+sirq1+st1))
    idle1=$((i1+w1))

    sleep 1

    # Read the counters again, then calculate usage for the elapsed interval.
    if ! read -r u2 n2 s2 i2 w2 irq2 sirq2 st2 _ < /proc/stat; then
        echo "CPU usage unavailable: unable to read /proc/stat."
        return 1
    fi
    total2=$((u2+n2+s2+i2+w2+irq2+sirq2+st2))
    idle2=$((i2+w2))

    total_diff=$((total2-total1))
    idle_diff=$((idle2-idle1))

    if (( total_diff > 0 && idle_diff >= 0)); then
        usage=$(awk -v t="$total_diff" -v i="$idle_diff" \
            'BEGIN {printf "%.2f", (t-i)*100/t}')
        echo "CPU Usage: $usage%"
    else
        echo "CPU usage unavailable."
    fi
}

# 2. RAM Monitoring: display readable totals and calculate memory usage.
ram_monitor() {
    echo -e "\n${YELLOW}RAM Usage:${NC}"

    if command -v free >/dev/null 2>&1; then
        free -h
    else
        echo "free command is unavailable."
    fi

    echo ""
    awk '/MemTotal/ {total=$2}
         /MemAvailable/ {available=$2}
         END {
             if (total > 0) {
                 used=total-available
                 printf "RAM Used: %.2f%%\n", used*100/total
             } else {
                 print "RAM usage unavailable."
             }
         }' /proc/meminfo
}

# 3. Disk Monitoring: show all mounted filesystems in human-readable units.
disk_monitor() {
    echo -e "\n${YELLOW}Disk Usage:${NC}"
    df -h
}

# 4. Process Monitoring: list the ten processes using the most CPU.
process_monitor() {
    echo -e "\n${YELLOW}Top Running Processes:${NC}"

    ps -eo pid,comm,%cpu,%mem --sort=-%cpu | head -n 11
}

# 5. System Uptime: show uptime and the current date/time.
uptime_monitor() {
    echo -e "\n${YELLOW}System Uptime:${NC}"

    if command -v uptime >/dev/null 2>&1; then
        uptime -p
    else
        echo "uptime command is unavailable."
    fi

    echo ""
    echo "Current Date and Time:"
    date
}

# 6. Report generation: capture every monitoring category in a text file.
generate_report() {
    filename="system_report_$(date +%Y%m%d_%H%M%S).txt"

    # Save terminal colors and disable them inside the plain-text report.
    saved_green="$GREEN"
    saved_blue="$BLUE"
    saved_red="$RED"
    saved_yellow="$YELLOW"
    saved_nc="$NC"
    GREEN=''
    BLUE=''
    RED=''
    YELLOW=''
    NC=''

    # Redirect all command output into the timestamped report file.
    {
        echo "======================================"
        echo "      LINUX SYSTEM MONITORING REPORT"
        echo "======================================"

        echo ""
        echo "Report Date: $(date)"

        echo ""
        echo "----- CPU INFORMATION -----"
        cpu_monitor

        echo ""
        echo "----- RAM INFORMATION -----"
        ram_monitor

        echo ""
        echo "----- DISK INFORMATION -----"
        disk_monitor

        echo ""
        echo "----- PROCESS INFORMATION -----"
        process_monitor

        echo ""
        echo "----- SYSTEM UPTIME -----"
        uptime_monitor

    } > "$filename"

    # Restore color settings for the main menu.
    GREEN="$saved_green"
    BLUE="$saved_blue"
    RED="$saved_red"
    YELLOW="$saved_yellow"
    NC="$saved_nc"

    echo -e "\n${GREEN}Report generated successfully!${NC}"
    echo "Saved as: $filename"
}

# Verify that this script is running in a Linux environment.
if [[ ! -d /proc || ! -d /sys ]]; then
    echo "Error: this script requires a Linux system."
    exit 1
fi

# Main Menu: repeatedly display options until the user exits.
while true
do
    header

    echo "1. CPU Usage Monitoring"
    echo "2. RAM Usage Monitoring"
    echo "3. Disk Usage Monitoring"
    echo "4. Running Processes"
    echo "5. System Uptime"
    echo "6. Generate Complete Report"
    echo "7. Exit"

    echo ""
    if ! read -r -p "Enter your choice (1-7): " choice; then
        echo
        echo "Input closed. Exiting."
        exit 0
    fi

    case "$choice" in
        1)
            # Show CPU usage as a menu option.
            header
            cpu_monitor
            ;;
        2)
            # Show RAM usage as a menu option.
            header
            ram_monitor
            ;;
        3)
            # Show disk usage as a menu option.
            header
            disk_monitor
            ;;
        4)
            # Show running processes as a menu option.
            header
            process_monitor
            ;;
        5)
            # Show uptime and date/time as a menu option.
            header
            uptime_monitor
            ;;
        6)
            # Generate a complete text report.
            header
            generate_report
            ;;
        7)
            # Exit cleanly when the user chooses option 7.
            echo -e "\n${GREEN}Thank you for using Linux System Monitor!${NC}"
            exit 0
            ;;
        *)
            # Handle choices outside the valid menu range.
            echo -e "\n${RED}Invalid choice! Please select 1-7.${NC}"
            ;;
    esac

    echo ""
    if ! read -r -p "Press Enter to return to Main Menu..."; then
        echo
        echo "Input closed. Exiting."
        exit 0
    fi
done