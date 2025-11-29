@echo off
    echo Starting backend...
    cd book\backend || exit /b 1
    python -m venv .venv
    .\.venv\Scripts\Activate.ps1
    pip install -r requirements.txt
    start uvicorn app:app --reload --port 8000
    timeout /t 2
    echo Starting frontend...
    cd ..\
    npm install
    npm start
