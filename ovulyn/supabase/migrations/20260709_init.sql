-- ==========================================
-- OvuLyn - Initial Database Schema
-- Run this script in the Supabase SQL Editor
-- ==========================================

-- 1. Create the Users Table
CREATE TABLE public.users (
  id UUID REFERENCES auth.users(id) ON DELETE CASCADE PRIMARY KEY,
  email TEXT NOT NULL,
  username TEXT UNIQUE,
  created_at TIMESTAMPTZ DEFAULT NOW(),
  subscription_tier TEXT DEFAULT 'free',
  is_active BOOLEAN DEFAULT true
);

-- 2. Create the Cycle Logs Table
CREATE TABLE public.cycle_logs (
  id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
  user_id UUID REFERENCES public.users(id) ON DELETE CASCADE,
  log_date DATE NOT NULL,
  flow_intensity INT DEFAULT 0 CHECK (flow_intensity >= 0 AND flow_intensity <= 5),
  symptoms JSONB DEFAULT '[]',
  moods JSONB DEFAULT '[]',
  ai_notes TEXT,
  created_at TIMESTAMPTZ DEFAULT NOW()
);

-- 3. Create the Predictions Table
CREATE TABLE public.predictions (
  id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
  user_id UUID REFERENCES public.users(id) ON DELETE CASCADE,
  predicted_period_start DATE NOT NULL,
  predicted_period_end DATE NOT NULL,
  predicted_ovulation DATE NOT NULL,
  confidence_score FLOAT DEFAULT 0.0,
  created_at TIMESTAMPTZ DEFAULT NOW()
);

-- ==========================================
-- ROW LEVEL SECURITY (RLS) POLICIES
-- ==========================================

-- Enable RLS on all tables
ALTER TABLE public.users ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.cycle_logs ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.predictions ENABLE ROW LEVEL SECURITY;

-- Users can read their own profile
CREATE POLICY "Users can read own profile" 
ON public.users FOR SELECT 
USING (auth.uid() = id);

-- Users can insert their own profile on signup
CREATE POLICY "Users can insert own profile" 
ON public.users FOR INSERT 
WITH CHECK (auth.uid() = id);

-- Users can update their own profile
CREATE POLICY "Users can update own profile" 
ON public.users FOR UPDATE 
USING (auth.uid() = id);

-- Users can read their own cycle logs
CREATE POLICY "Users can view own logs" 
ON public.cycle_logs FOR SELECT 
USING (auth.uid() = user_id);

-- Users can insert their own cycle logs
CREATE POLICY "Users can insert own logs" 
ON public.cycle_logs FOR INSERT 
WITH CHECK (auth.uid() = user_id);

-- Users can read their own predictions
CREATE POLICY "Users can view own predictions" 
ON public.predictions FOR SELECT 
USING (auth.uid() = user_id);

-- ==========================================
-- TRIGGERS & FUNCTIONS
-- ==========================================

-- Function to automatically create a user record in public.users when they sign up in auth.users
CREATE OR REPLACE FUNCTION public.handle_new_user()
RETURNS trigger AS $$
BEGIN
  INSERT INTO public.users (id, email)
  VALUES (new.id, new.email);
  RETURN new;
END;
$$ LANGUAGE plpgsql SECURITY DEFINER;

-- Trigger to fire the function on every new auth user creation
CREATE OR REPLACE TRIGGER on_auth_user_created
  AFTER INSERT ON auth.users
  FOR EACH ROW EXECUTE PROCEDURE public.handle_new_user();
