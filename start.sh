#!/bin/bash

# Verdi Studio - Easy Launch Script

# Get the directory where the script is located
DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" >/dev/null 2>&1 && pwd )"
cd "$DIR"

echo "-----------------------------------"
echo "  Verdi Studio - Launching App     "
echo "-----------------------------------"

# Check if virtual environment exists
if [ ! -d "venv" ]; then
    echo "[!] Virtual environment 'venv' not found."
    echo "[+] Creating virtual environment..."
    python3 -m venv venv
    if [ $? -ne 0 ]; then
        echo "[E] Failed to create virtual environment. Please ensure python3 is installed."
        exit 1
    fi
    
    echo "[+] Installing requirements..."
    source venv/bin/activate
    pip install --upgrade pip
    pip install -r requirements.txt
    if [ $? -ne 0 ]; then
        echo "[E] Failed to install requirements."
        exit 1
    fi
else
    echo "[+] Activating virtual environment..."
    source venv/bin/activate
fi

# Set default environment variables if not set
export MELODY_MODEL="${MELODY_MODEL:-llama3.1:8b}"
export OLLAMA_URL="${OLLAMA_URL:-http://localhost:11434/api/chat}"
export PORT="${PORT:-8000}"

echo "[+] Starting backend on http://localhost:$PORT"
echo "[+] Press Ctrl+C to stop."

# Move to backend and run
cd backend
uvicorn main:app --host 0.0.0.0 --port $PORT --reload
