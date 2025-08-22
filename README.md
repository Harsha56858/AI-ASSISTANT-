## Jarvis-like Voice Assistant (Windows)

A lightweight, offline-capable voice assistant for Windows that listens for commands, controls your laptop (open apps, search the web, system info, volume, lock, screenshots, etc.), and replies via speech.

### Features
- Always-on listening with a short phrase-time limit
- Wake word optional (say "jarvis" or speak commands directly)
- Open common apps: Notepad, Calculator, Chrome/Edge (configurable)
- Web search and website open
- Type text, press keys, take screenshots
- System info: time, date, battery, CPU usage
- Volume control (master), mute/unmute
- Lock workstation
- Extensible command router for custom commands

### Requirements
- Windows 10/11
- Python 3.10+

### Quick Start
1) Create and activate virtualenv
```powershell
python -m venv .venv
. .venv\Scripts\Activate.ps1
```

2) Install dependencies
```powershell
pip install -r requirements.txt

# If PyAudio fails on Windows:
pip install pipwin
pipwin install pyaudio
```

3) Run
```powershell
python -m jarvis.jarvis
```

Say a command like:
- "jarvis open notepad"
- "search for weather in hyderabad"
- "what's the battery"
- "volume up" / "volume down" / "mute" / "unmute"
- "lock my computer"

### Common Issues
- Microphone not detected: ensure your default recording device is set and not in use by another app.
- PyAudio install error: use the pipwin workaround shown above.
- Chrome not opening: ensure Chrome is in PATH; otherwise update `APP_ALIASES` in `jarvis/commands.py` to full path.

### Project Structure
```
my ai/
  README.md
  requirements.txt
  jarvis/
    __init__.py
    jarvis.py
    voice.py
    commands.py
    utils.py
```

### Extend Commands
Add new intent handlers in `jarvis/commands.py` and map phrases in `jarvis.jarvis.CommandRouter._route`.

### Safety
Potentially disruptive actions (shutdown/restart) are disabled by default. Implement with care.


