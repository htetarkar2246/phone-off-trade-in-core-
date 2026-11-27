-- Off Labs Trade-In Core System — Initial PostgreSQL Schema
-- Project: vtuqrjujfrujnckrndor

CREATE TABLE IF NOT EXISTS business_unit (
  id TEXT PRIMARY KEY,
  code TEXT UNIQUE NOT NULL,
  name TEXT NOT NULL,
  currency TEXT NOT NULL CHECK (currency IN ('MMK', 'THB')),
  ceir_enabled BOOLEAN NOT NULL DEFAULT FALSE,
  buyback_enabled BOOLEAN NOT NULL DEFAULT TRUE,
  enabled_categories TEXT[] NOT NULL DEFAULT ARRAY['iphone','ipad','mac','apple_watch'],
  is_active BOOLEAN NOT NULL DEFAULT TRUE,
  tagline TEXT NOT NULL DEFAULT '',
  created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE TABLE IF NOT EXISTS users_profile (
  id TEXT PRIMARY KEY,
  username TEXT UNIQUE NOT NULL,
  email TEXT UNIQUE NOT NULL,
  full_name TEXT NOT NULL,
  password_hash TEXT NOT NULL DEFAULT '',
  global_role TEXT NOT NULL CHECK (global_role IN ('superadmin', 'admin', 'user')),
  is_active BOOLEAN NOT NULL DEFAULT TRUE,
  created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE TABLE IF NOT EXISTS business_unit_membership (
  id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  user_id TEXT NOT NULL REFERENCES users_profile(id) ON DELETE CASCADE,
  business_unit_id TEXT NOT NULL REFERENCES business_unit(id) ON DELETE CASCADE,
  device_category TEXT NOT NULL CHECK (device_category IN ('iphone', 'ipad', 'mac', 'apple_watch')),
  role TEXT NOT NULL CHECK (role IN ('admin', 'user')),
  UNIQUE (user_id, business_unit_id, device_category)
);

CREATE TABLE IF NOT EXISTS catalog_device_model (
  id TEXT PRIMARY KEY,
  business_unit_id TEXT NOT NULL REFERENCES business_unit(id) ON DELETE CASCADE,
  category TEXT NOT NULL CHECK (category IN ('iphone', 'ipad', 'mac', 'apple_watch')),
  name TEXT NOT NULL,
  sort_order INT NOT NULL DEFAULT 1,
  is_active BOOLEAN NOT NULL DEFAULT TRUE,
  is_archived BOOLEAN NOT NULL DEFAULT FALSE,
  created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE TABLE IF NOT EXISTS catalog_device_variant (
  id TEXT PRIMARY KEY,
  model_id TEXT NOT NULL REFERENCES catalog_device_model(id) ON DELETE CASCADE,
  name TEXT NOT NULL,
  storage TEXT,
  color TEXT,
  chip TEXT,
  is_active BOOLEAN NOT NULL DEFAULT TRUE,
  created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE TABLE IF NOT EXISTS pricing_device_variant_price (
  variant_id TEXT PRIMARY KEY REFERENCES catalog_device_variant(id) ON DELETE CASCADE,
  base_price NUMERIC NOT NULL DEFAULT 0,
  max_deduction_value NUMERIC NOT NULL DEFAULT 0,
  lcd_minor NUMERIC NOT NULL DEFAULT 0,
  lcd_major NUMERIC NOT NULL DEFAULT 0,
  body_minor NUMERIC NOT NULL DEFAULT 0,
  body_major NUMERIC NOT NULL DEFAULT 0,
  battery_95_to_81_max NUMERIC NOT NULL DEFAULT 0,
  battery_fair NUMERIC NOT NULL DEFAULT 0,
  battery_service_fee NUMERIC NOT NULL DEFAULT 0,
  gnext_95 NUMERIC NOT NULL DEFAULT 0,
  missing_box NUMERIC NOT NULL DEFAULT 0,
  missing_cable NUMERIC NOT NULL DEFAULT 0,
  camera_spots_deduction NUMERIC NOT NULL DEFAULT 0,
  ceir_unregistered_deduction NUMERIC NOT NULL DEFAULT 0,
  buy_back_deduct_price NUMERIC NOT NULL DEFAULT 0,
  updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE TABLE IF NOT EXISTS tradein_submission (
  id TEXT PRIMARY KEY,
  reference_code TEXT UNIQUE NOT NULL,
  business_unit_id TEXT NOT NULL REFERENCES business_unit(id),
  business_unit_code TEXT NOT NULL,
  business_unit_name TEXT NOT NULL,
  currency TEXT NOT NULL CHECK (currency IN ('MMK', 'THB')),
  category TEXT NOT NULL CHECK (category IN ('iphone', 'ipad', 'mac', 'apple_watch')),
  model_id TEXT NOT NULL,
  model_name TEXT NOT NULL,
  variant_id TEXT NOT NULL,
  variant_name TEXT NOT NULL,
  transaction_type TEXT NOT NULL CHECK (transaction_type IN ('trade_in', 'buyback')),
  customer_name TEXT NOT NULL,
  customer_phone TEXT NOT NULL,
  customer_email TEXT,
  sales_person_name TEXT,
  device_model_number TEXT,
  device_color TEXT,
  sim_type TEXT,
  device_images_count INT NOT NULL DEFAULT 0,
  serial_or_imei TEXT NOT NULL,
  notes TEXT NOT NULL DEFAULT '',
  assessment JSONB NOT NULL,
  valuation JSONB NOT NULL,
  submitted_by_name TEXT NOT NULL,
  submitted_by_email TEXT NOT NULL,
  created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE TABLE IF NOT EXISTS public_deployment (
  id TEXT PRIMARY KEY,
  name TEXT NOT NULL,
  business_unit_id TEXT NOT NULL REFERENCES business_unit(id) ON DELETE CASCADE,
  business_unit_name TEXT NOT NULL,
  key_prefix TEXT NOT NULL,
  masked_key TEXT NOT NULL,
  status TEXT NOT NULL CHECK (status IN ('active', 'revoked')),
  created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
  last_rotated_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

CREATE TABLE IF NOT EXISTS audit_log (
  id TEXT PRIMARY KEY,
  actor_email TEXT NOT NULL,
  actor_role TEXT NOT NULL,
  action TEXT NOT NULL,
  target TEXT NOT NULL,
  business_unit_code TEXT,
  created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
