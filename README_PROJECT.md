Full fixed project (merged). Run instructions:

1) Frontend (Docusaurus)
   cd book
   # if package-lock.json exists and is out-of-sync, delete it then run:
   del package-lock.json
   rd /s /q node_modules
   npm install
   npm start

2) Backend (FastAPI)
   find backend folder (book/backend or backend)
   cd <backend>
   python -m venv .venv
   .\.venv\Scripts\Activate.ps1  # Windows PowerShell
   pip install -r requirements.txt
   copy .env.example .env
   # fill keys in .env
   python ingest.py
   uvicorn app:app --reload --port 8000

Security: rotate any keys that were previously committed.
