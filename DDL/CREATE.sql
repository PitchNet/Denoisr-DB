-- Users Table
create table users(
  id UUID DEFAULT gen_random_uuid()
  email_address TEXT UNIQUE NOT NULL,
  password_hash TEXT NOT NULL

  phone_number text,
  is_verified BOOLEAN DEFAULT FALSE,
  is_active BOOLEAN DEFAULT TRUE,

  created_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT CURRENT_TIMESTAMP
);




