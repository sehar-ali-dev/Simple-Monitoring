# Simple Monitoring

A lightweight monitoring solution using Netdata to track system metrics in real-time.

## Project Goal

This project provides a simple and automated way to set up Netdata monitoring on a Linux system. Netdata is a powerful, open-source monitoring tool that provides real-time insights into system performance including CPU, memory, disk, network, and application metrics.

## Requirements

- Linux-based operating system (Ubuntu/Debian recommended)
- `wget` installed
- `sudo` privileges
- Bash shell

## Setup and Usage

### 1. Setup

Run the setup script to install and start Netdata:

```bash
./setup.sh
```

This script will:
- Download and install Netdata using the official kickstart script
- Start the Netdata service
- Display the dashboard URL

### 2. Access the Dashboard

Once setup is complete, open your browser and navigate to:

```
http://localhost:19999
```

You will see a real-time dashboard displaying:
- CPU usage
- Memory usage
- Disk I/O
- Network traffic
- System processes
- And many more metrics

### 3. Test the Dashboard

To generate system load and see the dashboard update in real-time, run:

```bash
./test_dashboard.sh [duration]
```

Where `[duration]` is the number of seconds to generate load (default: 20 seconds).

This script will:
- Generate CPU load for the specified duration
- Display a message to open the dashboard and watch the spike
- Use the `stress` tool if available, or fallback to bash loops

Example:
```bash
./test_dashboard.sh 30
```

### 4. Cleanup

To remove Netdata from your system, run:

```bash
./cleanup.sh
```

This script will:
- Stop the Netdata service
- Remove Netdata using the official uninstaller
- Clean up installation files

## Troubleshooting

- If the dashboard doesn't load, check if Netdata is running: `sudo service netdata status`
- Ensure port 19999 is not blocked by your firewall
- For manual installation issues, visit: https://learn.netdata.cloud/

## License

This project is provided as-is for educational and monitoring purposes.


https://roadmap.sh/projects/simple-monitoring-dashboard
