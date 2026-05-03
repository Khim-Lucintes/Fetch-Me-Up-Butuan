# FetchMeUp Butuan - Project Checkpoint

## 🎯 Current Status
- **Project Setup:** Next.js App Router configured.
- **Database:** Supabase project connected successfully. Database schema applied.
- **Authentication:** Email OTP Authentication implemented for Signup and Login via `src/app/login/page.tsx`.

## 🗄️ Database Schema Applied
The following tables are live and Row Level Security (RLS) is enabled:
1. **`profiles`**: Manages both `user` and `driver` accounts.
2. **`locations`**: Tracks real-time lat/lng coordinates of active drivers.
3. **`rides`**: Stores all ride requests, status (pending, accepted, ongoing, completed), and pricing.
4. **`reviews`**: Stores user ratings and feedback for completed rides.

## 🔐 Authentication Details
- **Provider:** Supabase Email with OTP (One-Time Password).
- **Frontend File:** `src/app/login/page.tsx` handles both Login and Signup.
- **OTP Code Length:** Fixed — code was expecting 8 digits but Supabase sends **6 digits** by default. Changed all OTP input slots, validation, and UI text from 8 → 6.
- **Email Template:** The `{{ .Token }}` variable in Supabase's **Confirm signup** template is confirmed correct.

## 🚀 Next Steps
1. ~~**Fix OTP Delivery**~~ ✅ **DONE** — Fixed 8-digit → 6-digit mismatch in `src/app/login/page.tsx`. If still not receiving emails, check Spam folder or Supabase Dashboard → Auth → Logs.
2. **Dashboard UI:** Complete the User and Driver dashboards (`/dashboard/user` and `/dashboard/driver`).
3. **Ride Logic:** Implement the flow for users to request rides and drivers to accept them.
4. **Map Integration:** Integrate a map service (like Mapbox, Google Maps, or Leaflet) to show driver locations dynamically.
