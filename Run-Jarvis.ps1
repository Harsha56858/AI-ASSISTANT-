$ErrorActionPreference = "Stop"

# Go to script directory
Set-Location -Path (Split-Path -Parent $MyInvocation.MyCommand.Path)

# Create venv if missing
if (-not (Test-Path .\.venv)) {
	python -m venv .venv
}

# Activate venv
. .\.venv\Scripts\Activate.ps1

# Install requirements
python -m pip install --upgrade pip setuptools wheel
python -m pip install -r requirements.txt

# If PyAudio failed, try pipwin fallback
try {
	python -c "import pyaudio" | Out-Null
} catch {
	python -m pip install pipwin
	pipwin install pyaudio
}

# Run Jarvis
python -m jarvis.jarvis
