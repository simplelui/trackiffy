-- Trackiffy Database Schema
-- Created for Supabase PostgreSQL

-- =======================
-- 1. Users Table
-- =======================
CREATE TABLE users (
    id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
    email text UNIQUE NOT NULL,
    display_name text,
    created_at timestamp with time zone DEFAULT now(),
    updated_at timestamp with time zone DEFAULT now(),
    last_login_at timestamp,
    biometric_enabled boolean DEFAULT false,
    default_currency text DEFAULT 'PHP'
);

-- =======================
-- 2. PaymentMethods Table
-- =======================
CREATE TABLE payment_methods (
    id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
    user_id uuid REFERENCES users(id) ON DELETE CASCADE,
    method_type text,
    last4digits text,
    provider_name text,
    nickname text,
    is_default boolean DEFAULT false,
    created_at timestamp with time zone DEFAULT now(),
    updated_at timestamp with time zone DEFAULT now()
);

-- =======================
-- 3. Subscriptions Table
-- =======================
CREATE TABLE subscriptions (
    id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
    user_id uuid REFERENCES users(id) ON DELETE CASCADE,
    service_name text NOT NULL,
    service_logo_url text,
    cost numeric NOT NULL,
    currency text DEFAULT 'PHP',
    billing_cycle text DEFAULT 'monthly',
    next_payment_date timestamp,
    start_date timestamp,
    payment_method_id uuid REFERENCES payment_methods(id),
    status text DEFAULT 'active',
    total_amount_spent numeric DEFAULT 0,
    notes text,
    tags text[],
    management_url text,
    created_at timestamp with time zone DEFAULT now(),
    updated_at timestamp with time zone DEFAULT now()
);

-- =======================
-- 4. History Table
-- =======================
CREATE TABLE history (
    id uuid PRIMARY KEY DEFAULT gen_random_uuid(),
    user_id uuid REFERENCES users(id) ON DELETE CASCADE,
    subscription_id uuid REFERENCES subscriptions(id) ON DELETE CASCADE,
    event_type text,
    event_date timestamp with time zone DEFAULT now(),
    amount numeric,
    currency text,
    description text,
    related_data jsonb,
    created_at timestamp with time zone DEFAULT now()
);

-- =======================
-- 5. Settings Table
-- =======================
CREATE TABLE settings (
    user_id uuid PRIMARY KEY REFERENCES users(id) ON DELETE CASCADE,
    notification_enabled boolean DEFAULT true,
    reminders_before_days int DEFAULT 3,
    dark_mode_enabled boolean DEFAULT false,
    email_notifications_enabled boolean DEFAULT true,
    created_at timestamp with time zone DEFAULT now(),
    updated_at timestamp with time zone DEFAULT now()
);
