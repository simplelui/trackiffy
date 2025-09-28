# Trackiffy Website – Full Project Context (TypeScript + Supabase)

---

I want to design a **desktop-first website** called **Trackiffy** that tracks all subscription payments. The website should also be **mobile-responsive**. I will use **TypeScript for the frontend** (React + Vite) and **Supabase for the backend**. The website is **not a mobile or desktop app**; it’s purely a website.

---

## Project Description

Trackiffy is a subscription management website that allows users to:

- Sign up / log in  
- View a **Home** tab summarizing all subscriptions  
- View a **Tracking** tab to see active subscriptions, add new subscriptions, or cancel/manage them  
- View a **History** tab showing all past subscription events  
- Access a **Settings** tab to manage notifications, dark mode, and account preferences  

Goal: Provide **simple financial awareness** for everyone with a clean, minimalist interface.

---

## Tech Stack

**Frontend:**  
- React + TypeScript + Vite  
- Responsive CSS (TailwindCSS optional)  
- React Router (for page routing)  
- Optional: Charting library for spend visualization  

**Backend:**  
- Supabase (Authentication, Postgres database, APIs, real-time updates)  
- Tables for users, subscriptions, payment methods, history/logs, and settings  

---

## Project Structure (Website Version)

```
trackiffy/
├── public/                  # Static assets: images, logos, favicons
├── src/
│   ├── components/          # Reusable UI components
│   │   ├── common/          # Button, Input, Modal, Loader
│   │   ├── subscriptions/   # SubscriptionCard, PaymentMethodIcon
│   │   └── layout/          # Header, Footer, NavBar
│   ├── pages/
│   │   ├── Home.tsx          # Summary of subscriptions
│   │   ├── Tracking.tsx      # List of subscriptions + Add/Edit
│   │   ├── History.tsx       # Logs of past events
│   │   ├── Settings.tsx      # User preferences
│   │   ├── Login.tsx
│   │   ├── SignUp.tsx
│   │   └── Landing.tsx       # Marketing page
│   ├── hooks/               # Custom hooks: useAuth, useSubscriptions
│   ├── services/            # Supabase client, auth and CRUD functions
│   ├── styles/              # Global styles / theme
│   ├── utils/               # Helpers (formatting, validation)
│   ├── App.tsx
│   ├── main.tsx             # React entry point
│   └── routes.tsx           # Routing configuration
├── package.json
├── tsconfig.json
├── vite.config.ts
└── README.md
```

---

## Database Schema (Supabase / Postgres)

**Tables / Columns**

1. **users**
- id (UUID, PK)  
- email (unique)  
- password (hashed, if using custom auth)  
- display_name  
- created_at  
- updated_at  
- last_login_at  
- biometric_enabled (boolean)  
- default_currency (string, default: "PHP")  

2. **subscriptions**
- id (UUID, PK)  
- user_id (FK → users.id)  
- service_name  
- service_logo_url  
- cost (decimal)  
- currency  
- billing_cycle (ENUM: monthly, annual, weekly, quarterly, one-time, other)  
- next_payment_date (timestamp)  
- start_date (timestamp)  
- payment_method_id (FK → payment_methods.id)  
- status (ENUM: active, cancelled, paused, pending)  
- total_amount_spent  
- notes  
- tags (array of strings)  
- management_url  
- created_at  
- updated_at  

3. **payment_methods**
- id (UUID, PK)  
- user_id (FK → users.id)  
- method_type (ENUM: credit_card, debit_card, bank_transfer, paypal, gcash, other)  
- last4_digits  
- provider_name  
- nickname  
- is_default  
- created_at  
- updated_at  

4. **history**
- id (UUID, PK)  
- user_id (FK → users.id)  
- subscription_id (FK → subscriptions.id)  
- event_type (ENUM: payment_made, subscription_started, subscription_cancelled, cost_changed, payment_method_updated, next_payment_date_changed, reminder_sent, manual_entry)  
- event_date  
- amount  
- currency  
- description  
- related_data (JSONB)  
- created_at  

5. **settings**
- user_id (PK, FK → users.id)  
- notification_enabled (boolean, default: true)  
- reminders_before_days (integer, default: 3)  
- dark_mode_enabled (boolean, default: false)  
- email_notifications_enabled (boolean, default: true)  
- created_at  
- updated_at  

---

## User Flow (Website)

1. **Landing Page** → Sign Up / Log In  
2. **Authentication** → Create account / Log in / Biometric (optional)  
3. **Home Tab** → Subscription summary, total monthly/annual spend, upcoming payments  
4. **Tracking Tab** → View all subscriptions, Add / Edit / Cancel subscription  
5. **History Tab** → View all past payments and subscription changes  
6. **Settings Tab** → Manage notifications, dark mode, account info  
7. **Notifications** → Push/email reminders via Supabase functions  

---

## Styling Guidelines

- **Minimalist & clean**, inspired by Notion, Mint  
- **Color Palette:**  
  - Primary: #007AFF (Blue)  
  - Secondary: #34C759 (Green)  
  - Success: #34C759  
  - Warning: #FFD60A  
  - Error: #FF3B30  
  - Light bg: #FFFFFF, #F8F8F8, #E0E0E0  
  - Dark bg: #1C1C1E, #2C2C2E  
- **Typography:** Inter (Primary), fallback: Roboto / SF Pro  
- **Font Sizes:** H1: 28px, H2: 24px, Body: 16px, Caption: 14px  
- **Components:** Navigation tabs, buttons, input fields, cards, smooth animations, empty states  
- **Accessibility:** WCAG AA contrast, scalable text, touch targets, semantic labels  
- **Dark Mode:** Fully supported, respects system preference  

---

## Supabase Integration Notes

- **Authentication:** Supabase Auth for email/password, OAuth (Google, Apple optional)  
- **Database:** Postgres tables as described above  
- **Real-time:** Use Supabase real-time for subscription updates  
- **API calls:** Frontend services handle CRUD with Supabase client  
- **Security:** RLS policies to restrict data per user  

---

**Instructions for AI in a new chat:**  
- Use this context to provide code snippets, architecture suggestions, or guidance for **TypeScript + Supabase** implementation of Trackiffy.  
- Consider **desktop-first responsive website** design, not mobile or desktop apps.  
- Keep the **user flow, schema, and styling** as defined above.

