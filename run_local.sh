#!/bin/bash
echo "Start backend..."
cd book/backend || exit 1
python -m venv .venv
source .venv/bin/activate
pip install -r requirements.txt
uvicorn app:app --reload --port 8000 &
echo "Start frontend..."
cd ../
npm install
npm start
