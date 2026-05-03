-- ============================================================
-- FetchMeUp Butuan - Seed Data (1 Admin + 6 Riders + 3 Drivers)
-- Run this in: Supabase Dashboard > SQL Editor > New Query
-- Password for all test accounts: Password123!
-- Admin password: admin123
-- ============================================================

-- Allow 'admin' role in the profiles table
ALTER TABLE profiles DROP CONSTRAINT IF EXISTS profiles_role_check;
ALTER TABLE profiles ADD CONSTRAINT profiles_role_check
  CHECK (role IN ('user', 'driver', 'admin'));

-- Step 1: Insert users into auth.users
-- The on_auth_user_created trigger will auto-create their profiles

INSERT INTO auth.users (
  id,
  instance_id,
  email,
  encrypted_password,
  email_confirmed_at,
  raw_user_meta_data,
  role,
  aud,
  created_at,
  updated_at
) VALUES
  -- =================== 6 RIDERS ===================
  (
    gen_random_uuid(), '00000000-0000-0000-0000-000000000000',
    'maria.santos@fetchmeup.test',
    crypt('Password123!', gen_salt('bf')),
    now(),
    '{"full_name": "Maria Santos", "role": "user"}',
    'authenticated', 'authenticated', now(), now()
  ),
  (
    gen_random_uuid(), '00000000-0000-0000-0000-000000000000',
    'juan.dela.cruz@fetchmeup.test',
    crypt('Password123!', gen_salt('bf')),
    now(),
    '{"full_name": "Juan Dela Cruz", "role": "user"}',
    'authenticated', 'authenticated', now(), now()
  ),
  (
    gen_random_uuid(), '00000000-0000-0000-0000-000000000000',
    'ana.reyes@fetchmeup.test',
    crypt('Password123!', gen_salt('bf')),
    now(),
    '{"full_name": "Ana Reyes", "role": "user"}',
    'authenticated', 'authenticated', now(), now()
  ),
  (
    gen_random_uuid(), '00000000-0000-0000-0000-000000000000',
    'carlo.bautista@fetchmeup.test',
    crypt('Password123!', gen_salt('bf')),
    now(),
    '{"full_name": "Carlo Bautista", "role": "user"}',
    'authenticated', 'authenticated', now(), now()
  ),
  (
    gen_random_uuid(), '00000000-0000-0000-0000-000000000000',
    'jessica.garcia@fetchmeup.test',
    crypt('Password123!', gen_salt('bf')),
    now(),
    '{"full_name": "Jessica Garcia", "role": "user"}',
    'authenticated', 'authenticated', now(), now()
  ),
  (
    gen_random_uuid(), '00000000-0000-0000-0000-000000000000',
    'mark.villanueva@fetchmeup.test',
    crypt('Password123!', gen_salt('bf')),
    now(),
    '{"full_name": "Mark Villanueva", "role": "user"}',
    'authenticated', 'authenticated', now(), now()
  ),

  -- =================== 3 DRIVERS ===================
  (
    gen_random_uuid(), '00000000-0000-0000-0000-000000000000',
    'pedro.mendoza@fetchmeup.test',
    crypt('Password123!', gen_salt('bf')),
    now(),
    '{"full_name": "Pedro Mendoza", "role": "driver"}',
    'authenticated', 'authenticated', now(), now()
  ),
  (
    gen_random_uuid(), '00000000-0000-0000-0000-000000000000',
    'roberto.aquino@fetchmeup.test',
    crypt('Password123!', gen_salt('bf')),
    now(),
    '{"full_name": "Roberto Aquino", "role": "driver"}',
    'authenticated', 'authenticated', now(), now()
  ),
  (
    gen_random_uuid(), '00000000-0000-0000-0000-000000000000',
    'lito.fernandez@fetchmeup.test',
    crypt('Password123!', gen_salt('bf')),
    now(),
    '{"full_name": "Lito Fernandez", "role": "driver"}',
    'authenticated', 'authenticated', now(), now()
  ),

  -- =================== 1 ADMIN ===================
  (
    gen_random_uuid(), '00000000-0000-0000-0000-000000000000',
    'fetchmeup@gmail.com',
    crypt('admin123', gen_salt('bf')),
    now(),
    '{"full_name": "FetchMeUp Admin", "role": "admin"}',
    'authenticated', 'authenticated', now(), now()
  );

-- Step 2: Verify the profiles were auto-created by the trigger
SELECT 
  p.full_name,
  p.email,
  p.role,
  p.created_at
FROM profiles p
ORDER BY p.role, p.full_name;
