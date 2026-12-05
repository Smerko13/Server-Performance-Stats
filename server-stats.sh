# This is a script that can analyse basic server performance stats



echo "Server Performance Stats:"
echo ""
top -b -n2 -d 1 | grep "Cpu(s)" | tail -n 1 | awk '{print "CPU Usage: " 100 - $8 "%"}'
# -b : batch mode operation - Outupts plain text instead of an interactive display so that it can be parsed by other programs
# -n2 : number of iterations to run -  first iteration us always the average since boot, so we run it twice to get the current usage
# -d 1 : delay between iterations in seconds, used to give the system time to update the stats
# grep "Cpu(s)" : filters the output to only show the line containing CPU usage information
# tail -n 1 : gets the last line of the output, which contains the current CPU usage (second iteration)
# awk '{print "CPU Usage: " 100 - $8 "%"}' : uses awk to calculate the CPU usage percentage by subtracting the idle percentage (field 8) from 100 and formats the output as "CPU Usage: X%"
echo ""
free -m| grep "Mem" | awk '{print "Memory Usage: " $3 " MiB/" $2 " MiB (" $3/$2*100 "%)"}'
# free -m : displays memory usage in megabytes
# grep "Mem" : filters the output to only show the line containing memory usage information
# awk '{print "Memory Usage: " $3 " MiB/" $2 " MiB (" $3/$2*100 "%)"}' : uses awk to format the output as "Memory Usage: used/total (percentage%)" by calculating the percentage of used memory
echo ""
df -m / | awk 'NR==2 {printf "Disk Usage: %s MiB/%s MiB (%.2f%%)\n", $3, $2, $3/$2*100}'
# df -m / : displays disk usage for the root filesystem in megabytes
# awk 'NR==2 {printf "Disk Usage: %s MiB/%s MiB (%.2f%%)\n", $3, $2, $3/$2*100}' : uses awk to format the output as "Disk Usage: used/total (percentage%)" by calculating the percentage of used disk space, and only processes the second line of the output (which contains the relevant information for the root filesystem)

echo ""
ps -eo pid,comm,%cpu --sort=-%cpu | head -n 6 | awk 'NR==1 {print "Top CPU Processes:"} NR>1 {print "PID: " $1 ", Command: " $2 ", CPU Usage: " $3 "%"}'
# ps -eo pid,comm,%cpu --sort=-%cpu : lists all processes with their PID, command name, and CPU usage percentage, sorted by CPU usage in descending order
# head -n 6 : gets the top 5 processes (plus the header line)
# awk 'NR==1 {print "Top CPU Processes:"} NR>1 {print "PID: " $1 ", Command: " $2 ", CPU Usage: " $3 "%"}' : uses awk to format the output, printing a header line for the top CPU processes and then printing the PID, command name, and CPU usage percentage for each of the top 5 processes

echo ""
ps -eo pid,comm,%mem --sort=-%mem | head -n 6 | awk 'NR==1 {print "Top Memory Processes:"} NR>1 {print "PID: " $1 ", Command: " $2 ", Memory Usage: " $3 "%"}'
# ps -eo pid,comm,%mem --sort=-%mem : lists all processes with their PID, command name, and memory usage percentage, sorted by memory usage in descending order
# head -n 6 : gets the top 5 processes (plus the header line)
# awk 'NR==1 {print "Top Memory Processes:"} NR>1 {print "PID: " $1 ", Command: " $2 ", Memory Usage: " $3 "%"}' : uses awk to format the output, printing a header line for the top memory processes and then printing the PID, command name, and memory usage percentage for each of the top 5 processes

echo ""
echo "End of Server Performance Stats"