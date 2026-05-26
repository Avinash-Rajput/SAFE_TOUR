# SafeTour

Urban safety scores, one-tap SOS, and live location sharing for Indian cities.

## Stack

| Layer      | Technology                         |
|------------|-------------------------------------|
| Mobile     | Flutter (Android) + Riverpod        |
| Backend    | Python FastAPI + SQLAlchemy async   |
| Database   | Supabase (PostgreSQL)               |
| Auth       | Firebase Auth (Google + Phone OTP)  |
| Maps       | Google Maps SDK for Android         |
| SMS/WA     | Twilio                              |
| LLM        | Gemini (data pipeline)              |
| Hosting    | Render (backend) + Vercel (web)     |

## Repository Structure
safetour/
├── mobile/       Flutter Android app
├── backend/      FastAPI Python backend
├── pipeline/     Nightly data scraping & scoring
├── web-viewer/   Next.js live location browser view
└── docs/         PRD and technical specs

## Getting Started

### Backend
```bash
cd backend
python -m venv venv && source venv/bin/activate
pip install -r requirements.txt
cp ../.env.example .env   # fill in your keys
uvicorn app.main:app --reload
# API live at: http://localhost:8000
# Docs at: http://localhost:8000/docs
```

### Mobile
```bash
cd mobile
flutter pub get
flutter run \
  --dart-define=API_BASE_URL=http://10.0.2.2:8000/api/v1 \
  --dart-define=GOOGLE_MAPS_API_KEY=YOUR_KEY_HERE
```

### Web Viewer
```bash
cd web-viewer
npm install
npm run dev
```

## Branch Strategy

- `main` → production only, 2 TL approvals required
- `dev` → integration branch, all PRs target here, 1 TL approval required
- `feature/PX-XXX-short-name` → per task branches

## Team

| Role  | Owns                                        |
|-------|----------------------------------------------|
| TL-A  | Backend, Data Pipeline, Supabase, DevOps     |
| TL-B  | Flutter architecture, Maps, Firebase Auth    |
| Dev-1 | API endpoints, scoring, backend features     |
| Dev-2 | Flutter screens, state management, UI polish |
