# NetFlow Analyzer

A real-time network traffic analyzer built with Python, Flask, and Scapy. This tool captures network packets, identifies protocols, detects suspicious traffic, and displays analytics on a modern dashboard.

## Features

- **Real-time Packet Capture**: Capture network packets from all interfaces
- **Protocol Analysis**: Identify TCP, UDP, ICMP, HTTP, DNS, ARP, and more
- **Suspicious Traffic Detection**: 
  - Port scanning detection
  - Packet burst detection
  - Suspicious port alerts
  - Large/invalid packet detection
- **Live Dashboard**:
  - Real-time packet table
  - Protocol distribution chart
  - Traffic timeline
  - Security alerts panel

## Prerequisites

### Windows
1. Install [Npcap](https://npcap.com/) (required for packet capture)
   - Download the installer from https://npcap.com/#download
   - Run the installer with default options
   - **Important**: Check "Install Npcap in WinPcap API-compatible mode"

### Python
- Python 3.8 or higher

## Installation

1. **Navigate to the backend directory:**
   ```bash
   cd backend
   ```

2. **Create a virtual environment (recommended):**
   ```bash
   python -m venv venv
   ```

3. **Activate the virtual environment:**
   - Windows: `venv\Scripts\activate`
   - Linux/Mac: `source venv/bin/activate`

4. **Install dependencies:**
   ```bash
   pip install -r requirements.txt
   ```

## Running the Application

### Important: Run as Administrator

Packet capture requires administrator privileges.

**Windows (Command Prompt as Administrator):**
```bash
cd backend
python app.py
```

**Or activate venv first:**
```bash
cd backend
venv\Scripts\activate
python app.py
```

The server will start on http://localhost:5000

## Usage

1. Open your browser and navigate to http://localhost:5000
2. Click **Start Capture** to begin packet capture
3. Watch as packets are captured and analyzed in real-time
4. View protocol distribution in the pie chart
5. Monitor security alerts in the alerts panel
6. Click **Stop Capture** to stop capturing packets

## Project Structure

```
network traffic analyzer/
├── backend/
│   ├── app.py              # Flask application + Socket.IO
│   ├── packet_capture.py   # Scapy packet capture module
│   ├── protocol_analyzer.py # Protocol detection logic
│   ├── threat_detector.py  # Suspicious traffic detection
│   └── requirements.txt    # Python dependencies
├── frontend/
│   ├── index.html          # Main dashboard
│   ├── css/
│   │   └── style.css       # Dashboard styling
│   └── js/
│       └── dashboard.js    # Frontend logic + Charts
├── SPEC.md                 # Project specification
└── README.md              # This file
```

## API Endpoints

| Endpoint | Method | Description |
|----------|--------|-------------|
| `/api/status` | GET | Get capture status |
| `/api/start_capture` | POST | Start packet capture |
| `/api/stop_capture` | POST | Stop packet capture |
| `/api/packets` | GET | Get captured packets |
| `/api/stats` | GET | Get traffic statistics |
| `/api/alerts` | GET | Get alerts |
| `/api/clear_alerts` | POST | Clear all alerts |

## Troubleshooting

### "Permission Denied" or "Access Denied"
- Run the application as Administrator
- Make sure Npcap is installed correctly

### No packets captured
- Check if you have an active network interface
- Some networks may block promiscuous mode
- Try with a different network interface

### Socket connection errors
- Make sure no other application is using port 5000
- Check your firewall settings

## Security Note

This tool is for educational and legitimate network monitoring purposes only. Always ensure you have proper authorization before capturing network traffic on any network that you do not own.

