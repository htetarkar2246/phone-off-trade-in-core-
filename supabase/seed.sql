-- Off Labs Trade-In Core System — Seed Data (Phone Off MMK & Phone Off BKK THB)

INSERT INTO business_unit (id, code, name, currency, ceir_enabled, buyback_enabled, enabled_categories, is_active, tagline)
VALUES
  ('bu-phone-off', 'phone-off', 'Phone Off', 'MMK', TRUE, TRUE, ARRAY['iphone','ipad','mac','apple_watch'], TRUE, 'Myanmar flagship Apple trade-in & buyback unit'),
  ('bu-phone-off-bkk', 'phone-off-bkk', 'Phone Off BKK', 'THB', FALSE, TRUE, ARRAY['iphone','ipad','mac','apple_watch'], TRUE, 'Bangkok retail & partner trade-in desk')
ON CONFLICT (id) DO NOTHING;

INSERT INTO users_profile (id, username, email, full_name, password_hash, global_role, is_active)
VALUES
  ('usr-super', 'offlabs.super', 'superadmin@offlabs.co', 'Kyaw Zin (Off Labs HQ)', 'pbkdf2_sha256$100000$2af4e7bc8fe6116c8994434d9e6fe31f$fc3fb6455cba8915a4f73b0d3f85eb9179ae0d4ca5508e1640504360783e1dea', 'superadmin', TRUE),
  ('usr-mmk-admin', 'phoneoff.admin', 'admin.mmk@offlabs.co', 'Su Myat (Phone Off Admin)', 'pbkdf2_sha256$100000$2af4e7bc8fe6116c8994434d9e6fe31f$fc3fb6455cba8915a4f73b0d3f85eb9179ae0d4ca5508e1640504360783e1dea', 'admin', TRUE),
  ('usr-mmk-staff', 'phoneoff.user', 'user.mmk@offlabs.co', 'Min Khant (Phone Off Counter)', 'pbkdf2_sha256$100000$2af4e7bc8fe6116c8994434d9e6fe31f$fc3fb6455cba8915a4f73b0d3f85eb9179ae0d4ca5508e1640504360783e1dea', 'user', TRUE),
  ('usr-bkk-admin', 'bkk.admin', 'admin.bkk@offlabs.co', 'Nattapong (Phone Off BKK Admin)', 'pbkdf2_sha256$100000$2af4e7bc8fe6116c8994434d9e6fe31f$fc3fb6455cba8915a4f73b0d3f85eb9179ae0d4ca5508e1640504360783e1dea', 'admin', TRUE),
  ('usr-bkk-staff', 'bkk.user', 'user.bkk@offlabs.co', 'Ploy (Phone Off BKK Counter)', 'pbkdf2_sha256$100000$2af4e7bc8fe6116c8994434d9e6fe31f$fc3fb6455cba8915a4f73b0d3f85eb9179ae0d4ca5508e1640504360783e1dea', 'user', TRUE)
ON CONFLICT (id) DO NOTHING;

INSERT INTO business_unit_membership (user_id, business_unit_id, device_category, role)
VALUES
  ('usr-mmk-admin', 'bu-phone-off', 'iphone', 'admin'),
  ('usr-mmk-admin', 'bu-phone-off', 'ipad', 'admin'),
  ('usr-mmk-admin', 'bu-phone-off', 'mac', 'admin'),
  ('usr-mmk-admin', 'bu-phone-off', 'apple_watch', 'admin'),
  ('usr-mmk-staff', 'bu-phone-off', 'iphone', 'user'),
  ('usr-mmk-staff', 'bu-phone-off', 'ipad', 'user'),
  ('usr-bkk-admin', 'bu-phone-off-bkk', 'iphone', 'admin'),
  ('usr-bkk-admin', 'bu-phone-off-bkk', 'ipad', 'admin'),
  ('usr-bkk-admin', 'bu-phone-off-bkk', 'mac', 'admin'),
  ('usr-bkk-admin', 'bu-phone-off-bkk', 'apple_watch', 'admin'),
  ('usr-bkk-staff', 'bu-phone-off-bkk', 'iphone', 'user'),
  ('usr-bkk-staff', 'bu-phone-off-bkk', 'ipad', 'user'),
  ('usr-bkk-staff', 'bu-phone-off-bkk', 'mac', 'user'),
  ('usr-bkk-staff', 'bu-phone-off-bkk', 'apple_watch', 'user')
ON CONFLICT (user_id, business_unit_id, device_category) DO NOTHING;

INSERT INTO catalog_device_model (id, business_unit_id, category, name, sort_order, is_active, is_archived)
VALUES
  ('m-mmk-16pm', 'bu-phone-off', 'iphone', 'iPhone 16 Pro Max', 1, TRUE, FALSE),
  ('m-mmk-15p', 'bu-phone-off', 'iphone', 'iPhone 15 Pro', 2, TRUE, FALSE),
  ('m-mmk-ipad-pro', 'bu-phone-off', 'ipad', 'iPad Pro 11" (M4)', 1, TRUE, FALSE),
  ('m-mmk-mbp14', 'bu-phone-off', 'mac', 'MacBook Pro 14" (M3 Pro)', 1, TRUE, FALSE),
  ('m-mmk-awu2', 'bu-phone-off', 'apple_watch', 'Apple Watch Ultra 2', 1, TRUE, FALSE),
  ('m-bkk-16pm', 'bu-phone-off-bkk', 'iphone', 'iPhone 16 Pro Max', 1, TRUE, FALSE),
  ('m-bkk-15p', 'bu-phone-off-bkk', 'iphone', 'iPhone 15 Pro', 2, TRUE, FALSE),
  ('m-bkk-ipad-air', 'bu-phone-off-bkk', 'ipad', 'iPad Air 11" (M2)', 1, TRUE, FALSE),
  ('m-bkk-mba13', 'bu-phone-off-bkk', 'mac', 'MacBook Air 13" (M3)', 1, TRUE, FALSE),
  ('m-bkk-aw10', 'bu-phone-off-bkk', 'apple_watch', 'Apple Watch Series 10', 1, TRUE, FALSE)
ON CONFLICT (id) DO NOTHING;

INSERT INTO catalog_device_variant (id, model_id, name, storage, is_active)
VALUES
  ('v-mmk-16pm-256', 'm-mmk-16pm', '256GB · Desert Titanium', '256GB', TRUE),
  ('v-mmk-16pm-512', 'm-mmk-16pm', '512GB · Natural Titanium', '512GB', TRUE),
  ('v-mmk-15p-128', 'm-mmk-15p', '128GB · Blue Titanium', '128GB', TRUE),
  ('v-mmk-15p-256', 'm-mmk-15p', '256GB · Black Titanium', '256GB', TRUE),
  ('v-mmk-ipad-256', 'm-mmk-ipad-pro', '256GB · Wi-Fi', '256GB', TRUE),
  ('v-mmk-mbp14-512', 'm-mmk-mbp14', '18GB / 512GB · Space Black', '512GB', TRUE),
  ('v-mmk-awu2-49', 'm-mmk-awu2', '49mm · Titanium GPS + Cellular', '49mm', TRUE),
  ('v-bkk-16pm-256', 'm-bkk-16pm', '256GB · Natural Titanium', '256GB', TRUE),
  ('v-bkk-16pm-512', 'm-bkk-16pm', '512GB · White Titanium', '512GB', TRUE),
  ('v-bkk-15p-256', 'm-bkk-15p', '256GB · Natural Titanium', '256GB', TRUE),
  ('v-bkk-ipad-128', 'm-bkk-ipad-air', '128GB · Wi-Fi', '128GB', TRUE),
  ('v-bkk-mba13-256', 'm-bkk-mba13', '16GB / 256GB · Midnight', '256GB', TRUE),
  ('v-bkk-aw10-46', 'm-bkk-aw10', '46mm · Jet Black GPS', '46mm', TRUE)
ON CONFLICT (id) DO NOTHING;

INSERT INTO pricing_device_variant_price (
  variant_id, base_price, max_deduction_value, lcd_minor, lcd_major, body_minor, body_major,
  battery_95_to_81_max, battery_fair, battery_service_fee, gnext_95, missing_box, missing_cable,
  camera_spots_deduction, ceir_unregistered_deduction, buy_back_deduct_price
)
VALUES
  ('v-mmk-16pm-256', 4800000, 1200000, 240000, 672000, 192000, 528000, 240000, 336000, 150000, 80000, 100000, 50000, 180000, 350000, 200000),
  ('v-mmk-16pm-512', 5400000, 1350000, 270000, 756000, 216000, 594000, 270000, 378000, 150000, 80000, 100000, 50000, 180000, 350000, 200000),
  ('v-mmk-15p-128', 3400000, 850000, 170000, 476000, 136000, 374000, 170000, 238000, 150000, 80000, 100000, 50000, 180000, 350000, 200000),
  ('v-mmk-15p-256', 3750000, 937500, 187500, 525000, 150000, 412500, 187500, 262500, 150000, 80000, 100000, 50000, 180000, 350000, 200000),
  ('v-mmk-ipad-256', 3600000, 900000, 180000, 504000, 144000, 396000, 180000, 252000, 150000, 80000, 100000, 50000, 180000, 0, 200000),
  ('v-mmk-mbp14-512', 6200000, 1550000, 310000, 868000, 248000, 682000, 310000, 434000, 150000, 80000, 100000, 50000, 180000, 0, 200000),
  ('v-mmk-awu2-49', 2400000, 600000, 120000, 336000, 96000, 264000, 120000, 168000, 150000, 80000, 100000, 50000, 180000, 0, 200000),
  ('v-bkk-16pm-256', 38500, 9625, 1925, 5390, 1540, 4235, 1925, 2695, 1500, 800, 1000, 500, 1800, 0, 2000),
  ('v-bkk-16pm-512', 43500, 10875, 2175, 6090, 1740, 4785, 2175, 3045, 1500, 800, 1000, 500, 1800, 0, 2000),
  ('v-bkk-15p-256', 29000, 7250, 1450, 4060, 1160, 3190, 1450, 2030, 1500, 800, 1000, 500, 1800, 0, 2000),
  ('v-bkk-ipad-128', 16500, 4125, 825, 2310, 660, 1815, 825, 1155, 1500, 800, 1000, 500, 1800, 0, 2000),
  ('v-bkk-mba13-256', 31000, 7750, 1550, 4340, 1240, 3410, 1550, 2170, 1500, 800, 1000, 500, 1800, 0, 2000),
  ('v-bkk-aw10-46', 11500, 2875, 575, 1610, 460, 1265, 575, 805, 1500, 800, 1000, 500, 1800, 0, 2000)
ON CONFLICT (variant_id) DO NOTHING;

INSERT INTO public_deployment (id, name, business_unit_id, business_unit_name, key_prefix, masked_key, status)
VALUES
  ('dep-1', 'Phone Off Web Widget', 'bu-phone-off', 'Phone Off', 'ol_live_mmk', 'ol_live_mmk_••••••••94a2', 'active'),
  ('dep-2', 'Phone Off BKK Partner Kiosk', 'bu-phone-off-bkk', 'Phone Off BKK', 'ol_live_bkk', 'ol_live_bkk_••••••••31f8', 'active')
ON CONFLICT (id) DO NOTHING;
