# SafeTour — System Architecture

## Services

| Service       | Purpose                          | Provider     |
|---------------|----------------------------------|--------------|
| Backend API   | REST API for mobile + web        | Render.com   |
| Database      | PostgreSQL with Realtime          | Supabase     |
| Auth          | Google + Phone OTP               | Firebase     |
| Push Notifs   | FCM for mobile alerts            | Firebase     |
| Maps          | Android maps + geocoding         | Google Cloud |
| SMS/WhatsApp  | SOS alert delivery               | Twilio       |
| LLM           | News extraction for pipeline     | Gemini       |
| Web Viewer    | Browser live-share viewer        | Vercel       |
| CDN/Storage   | GeoJSON + static data            | Supabase Storage |

## Data Flow

User Location → FastAPI → Supabase ← Pipeline (Nightly cron)
Mobile ← FastAPI ← Firebase Auth (token verification on every request)
SOS Trigger → FastAPI → Twilio → Contacts (SMS + WhatsApp)
