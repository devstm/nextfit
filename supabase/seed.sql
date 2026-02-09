-- Seed 50 fake trainer profiles for testing search, filtering, and pagination.
-- Run with: npx supabase db reset  (seed.sql is applied automatically after migrations)

-- Step 1: Create 50 fake auth users so the FK on trainer_profiles.user_id is satisfied.
-- Using deterministic UUIDs (00000000-0000-0000-0000-000000000001 .. 050) for easy reference.

INSERT INTO auth.users (id, instance_id, aud, role, email, encrypted_password, email_confirmed_at, created_at, updated_at, confirmation_token, raw_app_meta_data, raw_user_meta_data)
SELECT
  ('00000000-0000-0000-0000-' || lpad(i::text, 12, '0'))::uuid,
  '00000000-0000-0000-0000-000000000000'::uuid,
  'authenticated',
  'authenticated',
  'trainer' || i || '@example.com',
  extensions.crypt('password123', extensions.gen_salt('bf')),
  now(),
  now(),
  now(),
  '',
  '{"provider":"email","providers":["email"]}'::jsonb,
  '{}'::jsonb
FROM generate_series(1, 50) AS i;

-- Also create identities so Supabase auth doesn't complain
INSERT INTO auth.identities (id, user_id, provider_id, identity_data, provider, last_sign_in_at, created_at, updated_at)
SELECT
  gen_random_uuid(),
  ('00000000-0000-0000-0000-' || lpad(i::text, 12, '0'))::uuid,
  'trainer' || i || '@example.com',
  jsonb_build_object('sub', ('00000000-0000-0000-0000-' || lpad(i::text, 12, '0'))::text, 'email', 'trainer' || i || '@example.com'),
  'email',
  now(),
  now(),
  now()
FROM generate_series(1, 50) AS i;

-- Step 2: Insert 50 trainer profiles with varied data for search testing.
-- Variation axes: specializations, cities/countries, rate ranges, experience, availability, verification.

INSERT INTO public.trainer_profiles
  (user_id, display_name, bio, phone, specializations, certifications, experience_years, location, city, country, hourly_rate, currency, is_available, is_verified)
VALUES
-- 1: Weight loss specialist, New York
('00000000-0000-0000-0000-000000000001'::uuid,
 'Sarah Johnson',
 'Certified weight loss coach specializing in sustainable fat loss through nutrition and HIIT training. Former competitive swimmer.',
 '+1-212-555-0101',
 ARRAY['weight_loss', 'hiit', 'nutrition'],
 '[{"name":"NASM-CPT","issuer":"NASM","year":2018},{"name":"Precision Nutrition L1","issuer":"Precision Nutrition","year":2019}]'::jsonb,
 6,
 extensions.ST_MakePoint(-74.006, 40.7128)::extensions.geography,
 'New York', 'US',
 85.00, 'USD', true, true),

-- 2: Strength training, New York
('00000000-0000-0000-0000-000000000002'::uuid,
 'Mike Rodriguez',
 'Powerlifting coach with competitive background. Specializing in strength gains for beginners and intermediate lifters.',
 '+1-212-555-0102',
 ARRAY['strength_training', 'powerlifting'],
 '[{"name":"CSCS","issuer":"NSCA","year":2016}]'::jsonb,
 8,
 extensions.ST_MakePoint(-73.985, 40.748)::extensions.geography,
 'New York', 'US',
 120.00, 'USD', true, true),

-- 3: Yoga instructor, Los Angeles
('00000000-0000-0000-0000-000000000003'::uuid,
 'Priya Patel',
 'RYT-500 yoga teacher focusing on vinyasa and restorative yoga. Helps clients manage stress and improve flexibility.',
 '+1-310-555-0103',
 ARRAY['yoga', 'flexibility', 'meditation'],
 '[{"name":"RYT-500","issuer":"Yoga Alliance","year":2017},{"name":"Restorative Yoga Cert","issuer":"YogaWorks","year":2019}]'::jsonb,
 9,
 extensions.ST_MakePoint(-118.2437, 33.9425)::extensions.geography,
 'Los Angeles', 'US',
 95.00, 'USD', true, true),

-- 4: CrossFit coach, Los Angeles
('00000000-0000-0000-0000-000000000004'::uuid,
 'Jake Thompson',
 'CrossFit Level 2 trainer. Competitive CrossFit athlete. Focus on functional fitness and athletic performance.',
 '+1-310-555-0104',
 ARRAY['crossfit', 'functional_training', 'olympic_lifting'],
 '[{"name":"CrossFit L2","issuer":"CrossFit","year":2020}]'::jsonb,
 5,
 extensions.ST_MakePoint(-118.3287, 34.0195)::extensions.geography,
 'Los Angeles', 'US',
 110.00, 'USD', true, false),

-- 5: Rehab specialist, London
('00000000-0000-0000-0000-000000000005'::uuid,
 'Emma Williams',
 'Physiotherapy-trained personal trainer specializing in post-injury rehabilitation and chronic pain management.',
 '+44-20-5555-0105',
 ARRAY['rehabilitation', 'posture_correction', 'flexibility'],
 '[{"name":"CIMSPA Level 4","issuer":"CIMSPA","year":2015},{"name":"Sports Rehab Diploma","issuer":"Premier Training","year":2016}]'::jsonb,
 11,
 extensions.ST_MakePoint(-0.1276, 51.5074)::extensions.geography,
 'London', 'GB',
 75.00, 'GBP', true, true),

-- 6: Boxing trainer, London
('00000000-0000-0000-0000-000000000006'::uuid,
 'Marcus Brown',
 'Former amateur boxer turned fitness coach. Combines boxing drills with cardio for an intense full-body workout.',
 '+44-20-5555-0106',
 ARRAY['boxing', 'cardio', 'weight_loss'],
 '[{"name":"Level 3 PT","issuer":"Active IQ","year":2019}]'::jsonb,
 4,
 extensions.ST_MakePoint(-0.0877, 51.5155)::extensions.geography,
 'London', 'GB',
 60.00, 'GBP', true, false),

-- 7: Bodybuilding coach, Dubai
('00000000-0000-0000-0000-000000000007'::uuid,
 'Ahmed Al-Rashid',
 'IFBB Pro coach with 15 years experience preparing athletes for bodybuilding competitions. Expert in contest prep and nutrition.',
 '+971-4-555-0107',
 ARRAY['bodybuilding', 'nutrition', 'strength_training'],
 '[{"name":"IFBB Pro Card","issuer":"IFBB","year":2012},{"name":"Sports Nutrition Cert","issuer":"ISSN","year":2014}]'::jsonb,
 15,
 extensions.ST_MakePoint(55.2708, 25.2048)::extensions.geography,
 'Dubai', 'AE',
 200.00, 'USD', true, true),

-- 8: Pre/postnatal, Dubai
('00000000-0000-0000-0000-000000000008'::uuid,
 'Fatima Hassan',
 'Women-only training specialist focusing on prenatal and postnatal fitness. Certified in pelvic floor rehabilitation.',
 '+971-4-555-0108',
 ARRAY['prenatal', 'postnatal', 'weight_loss', 'yoga'],
 '[{"name":"Pre/Postnatal Cert","issuer":"ETA","year":2020},{"name":"ACE-CPT","issuer":"ACE","year":2018}]'::jsonb,
 6,
 extensions.ST_MakePoint(55.3094, 25.2582)::extensions.geography,
 'Dubai', 'AE',
 150.00, 'USD', true, true),

-- 9: Marathon/endurance, Berlin
('00000000-0000-0000-0000-000000000009'::uuid,
 'Klaus Weber',
 'Endurance running coach. Has trained athletes for Berlin Marathon, Ironman, and ultra-distance events.',
 '+49-30-555-0109',
 ARRAY['endurance', 'running', 'triathlon'],
 '[{"name":"DOSB Trainer A","issuer":"DOSB","year":2014}]'::jsonb,
 12,
 extensions.ST_MakePoint(13.405, 52.52)::extensions.geography,
 'Berlin', 'DE',
 70.00, 'EUR', true, true),

-- 10: Pilates instructor, Berlin
('00000000-0000-0000-0000-000000000010'::uuid,
 'Anna Schmidt',
 'Classical Pilates instructor trained at the Pilates Center Boulder. Focus on core strength and spinal health.',
 '+49-30-555-0110',
 ARRAY['pilates', 'core_training', 'posture_correction'],
 '[{"name":"Comprehensive Pilates","issuer":"Pilates Center Boulder","year":2017}]'::jsonb,
 7,
 extensions.ST_MakePoint(13.3889, 52.5170)::extensions.geography,
 'Berlin', 'DE',
 65.00, 'EUR', true, false),

-- 11: Senior fitness, Toronto
('00000000-0000-0000-0000-000000000011'::uuid,
 'David Chen',
 'Specializing in fitness for adults over 55. Focus on balance, mobility, bone density, and fall prevention.',
 '+1-416-555-0111',
 ARRAY['senior_fitness', 'balance', 'mobility'],
 '[{"name":"CSEP-CPT","issuer":"CSEP","year":2016},{"name":"Senior Fitness Specialist","issuer":"ACE","year":2018}]'::jsonb,
 10,
 extensions.ST_MakePoint(-79.3832, 43.6532)::extensions.geography,
 'Toronto', 'CA',
 70.00, 'CAD', true, true),

-- 12: MMA/martial arts, Toronto
('00000000-0000-0000-0000-000000000012'::uuid,
 'Kenji Tanaka',
 'Mixed martial arts conditioning coach. Black belt in Brazilian Jiu-Jitsu. Trains both competitive fighters and fitness clients.',
 '+1-416-555-0112',
 ARRAY['mma', 'martial_arts', 'functional_training', 'cardio'],
 '[{"name":"BJJ Black Belt","issuer":"IBJJF","year":2015},{"name":"CanFitPro PTS","issuer":"CanFitPro","year":2017}]'::jsonb,
 13,
 extensions.ST_MakePoint(-79.4000, 43.6600)::extensions.geography,
 'Toronto', 'CA',
 90.00, 'CAD', true, true),

-- 13: Online-only coach, Sydney
('00000000-0000-0000-0000-000000000013'::uuid,
 'Olivia Taylor',
 'Online fitness coach creating personalized programs. Flexible scheduling across time zones. Video call sessions.',
 '+61-2-5555-0113',
 ARRAY['weight_loss', 'nutrition', 'home_workouts'],
 '[{"name":"Certificate IV Fitness","issuer":"Fitness Australia","year":2019}]'::jsonb,
 3,
 extensions.ST_MakePoint(151.2093, -33.8688)::extensions.geography,
 'Sydney', 'AU',
 55.00, 'AUD', true, false),

-- 14: Calisthenics, Sydney
('00000000-0000-0000-0000-000000000014'::uuid,
 'Liam Foster',
 'Calisthenics and bodyweight training expert. Can train you anywhere — park, beach, or gym. Focus on progressive skills.',
 '+61-2-5555-0114',
 ARRAY['calisthenics', 'bodyweight', 'functional_training'],
 '[{"name":"Certificate III & IV","issuer":"Fitness Australia","year":2020}]'::jsonb,
 4,
 extensions.ST_MakePoint(151.2150, -33.8560)::extensions.geography,
 'Sydney', 'AU',
 65.00, 'AUD', true, true),

-- 15: Swimming coach, Paris
('00000000-0000-0000-0000-000000000015'::uuid,
 'Jean-Pierre Moreau',
 'Former national-level swimmer. Coaches swimming technique, water fitness, and triathlon swim preparation.',
 '+33-1-5555-0115',
 ARRAY['swimming', 'endurance', 'triathlon'],
 '[{"name":"BPJEPS AAN","issuer":"French Ministry of Sports","year":2013}]'::jsonb,
 14,
 extensions.ST_MakePoint(2.3522, 48.8566)::extensions.geography,
 'Paris', 'FR',
 80.00, 'EUR', true, true),

-- 16: Dance fitness, Paris
('00000000-0000-0000-0000-000000000016'::uuid,
 'Marie Dubois',
 'Zumba and dance fitness instructor. Making exercise fun through Latin-inspired dance workouts.',
 '+33-1-5555-0116',
 ARRAY['dance_fitness', 'cardio', 'weight_loss'],
 '[{"name":"Zumba B1","issuer":"Zumba","year":2018},{"name":"BPJEPS APT","issuer":"French Ministry of Sports","year":2017}]'::jsonb,
 5,
 extensions.ST_MakePoint(2.3400, 48.8600)::extensions.geography,
 'Paris', 'FR',
 50.00, 'EUR', true, false),

-- 17: Strength + nutrition, Chicago
('00000000-0000-0000-0000-000000000017'::uuid,
 'Brandon Davis',
 'Strength and conditioning coach with a nutrition-first approach. Believes 80% of results come from the kitchen.',
 '+1-312-555-0117',
 ARRAY['strength_training', 'nutrition', 'weight_loss'],
 '[{"name":"NASM-CPT","issuer":"NASM","year":2017},{"name":"Precision Nutrition L2","issuer":"Precision Nutrition","year":2021}]'::jsonb,
 7,
 extensions.ST_MakePoint(-87.6298, 41.8781)::extensions.geography,
 'Chicago', 'US',
 95.00, 'USD', true, true),

-- 18: HIIT specialist, Chicago
('00000000-0000-0000-0000-000000000018'::uuid,
 'Tiffany Moore',
 'High-intensity interval training specialist. Group and private sessions. Fast results for busy professionals.',
 '+1-312-555-0118',
 ARRAY['hiit', 'cardio', 'weight_loss', 'functional_training'],
 '[{"name":"ACE-GFI","issuer":"ACE","year":2020}]'::jsonb,
 3,
 extensions.ST_MakePoint(-87.6500, 41.8900)::extensions.geography,
 'Chicago', 'US',
 70.00, 'USD', true, false),

-- 19: Sports performance, Miami
('00000000-0000-0000-0000-000000000019'::uuid,
 'Carlos Gutierrez',
 'Athletic performance coach working with college and semi-pro athletes. Speed, agility, and power development.',
 '+1-305-555-0119',
 ARRAY['sports_performance', 'speed_agility', 'strength_training', 'olympic_lifting'],
 '[{"name":"CSCS","issuer":"NSCA","year":2015},{"name":"USAW L2","issuer":"USA Weightlifting","year":2017}]'::jsonb,
 10,
 extensions.ST_MakePoint(-80.1918, 25.7617)::extensions.geography,
 'Miami', 'US',
 130.00, 'USD', true, true),

-- 20: Beach body / aesthetic, Miami
('00000000-0000-0000-0000-000000000020'::uuid,
 'Jessica Reyes',
 'Aesthetic physique coach. Specializing in body recomposition — losing fat while building lean muscle.',
 '+1-305-555-0120',
 ARRAY['bodybuilding', 'weight_loss', 'nutrition'],
 '[{"name":"ISSA-CPT","issuer":"ISSA","year":2019}]'::jsonb,
 4,
 extensions.ST_MakePoint(-80.1300, 25.7900)::extensions.geography,
 'Miami', 'US',
 80.00, 'USD', true, true),

-- 21: Wheelchair / adaptive fitness, London
('00000000-0000-0000-0000-000000000021'::uuid,
 'James Clarke',
 'Adaptive fitness trainer working with clients who have physical disabilities. Wheelchair-accessible training programs.',
 '+44-20-5555-0121',
 ARRAY['adaptive_fitness', 'rehabilitation', 'strength_training'],
 '[{"name":"Level 4 Disability PT","issuer":"YMCA Awards","year":2018}]'::jsonb,
 8,
 extensions.ST_MakePoint(-0.1180, 51.5095)::extensions.geography,
 'London', 'GB',
 65.00, 'GBP', true, true),

-- 22: Kettlebell specialist, Moscow
('00000000-0000-0000-0000-000000000022'::uuid,
 'Dmitri Volkov',
 'Master of Sport in kettlebell lifting. Traditional Russian kettlebell training methods for strength and endurance.',
 '+7-495-555-0122',
 ARRAY['kettlebell', 'strength_training', 'endurance'],
 '[{"name":"Master of Sport","issuer":"Russian Kettlebell Federation","year":2010}]'::jsonb,
 16,
 extensions.ST_MakePoint(37.6173, 55.7558)::extensions.geography,
 'Moscow', 'RU',
 40.00, 'USD', true, false),

-- 23: Prenatal yoga, Mumbai
('00000000-0000-0000-0000-000000000023'::uuid,
 'Ananya Sharma',
 'Prenatal and postnatal yoga specialist. Gentle movement, breathing techniques, and stress relief for expecting mothers.',
 '+91-22-5555-0123',
 ARRAY['prenatal', 'yoga', 'meditation', 'flexibility'],
 '[{"name":"RPYT","issuer":"Yoga Alliance","year":2019}]'::jsonb,
 5,
 extensions.ST_MakePoint(72.8777, 19.0760)::extensions.geography,
 'Mumbai', 'IN',
 25.00, 'USD', true, true),

-- 24: Cricket fitness, Mumbai
('00000000-0000-0000-0000-000000000024'::uuid,
 'Rahul Mehta',
 'Sports-specific conditioning for cricket players. Focuses on rotational power, shoulder stability, and sprint endurance.',
 '+91-22-5555-0124',
 ARRAY['sports_performance', 'speed_agility', 'functional_training'],
 '[{"name":"NSCA-CSCS","issuer":"NSCA","year":2018}]'::jsonb,
 7,
 extensions.ST_MakePoint(72.8500, 19.0600)::extensions.geography,
 'Mumbai', 'IN',
 30.00, 'USD', true, false),

-- 25: TRX / suspension, Singapore
('00000000-0000-0000-0000-000000000025'::uuid,
 'Wei Lin Tan',
 'TRX and suspension training expert. Full-body workouts using minimal equipment. Great for travelers and home gyms.',
 '+65-5555-0125',
 ARRAY['trx', 'functional_training', 'core_training', 'home_workouts'],
 '[{"name":"TRX STC","issuer":"TRX Training","year":2019},{"name":"ACE-CPT","issuer":"ACE","year":2018}]'::jsonb,
 6,
 extensions.ST_MakePoint(103.8198, 1.3521)::extensions.geography,
 'Singapore', 'SG',
 100.00, 'USD', true, true),

-- 26: Kickboxing, Bangkok
('00000000-0000-0000-0000-000000000026'::uuid,
 'Somchai Prayut',
 'Muay Thai and kickboxing trainer. Traditional Thai boxing techniques combined with modern fitness training.',
 '+66-2-555-0126',
 ARRAY['martial_arts', 'boxing', 'cardio', 'weight_loss'],
 '[{"name":"Kru Level 3","issuer":"WMC","year":2014}]'::jsonb,
 12,
 extensions.ST_MakePoint(100.5018, 13.7563)::extensions.geography,
 'Bangkok', 'TH',
 35.00, 'USD', true, true),

-- 27: Olympic lifting, Tokyo
('00000000-0000-0000-0000-000000000027'::uuid,
 'Yuki Nakamura',
 'Olympic weightlifting coach. Former national team member. Technical coaching for snatch and clean & jerk.',
 '+81-3-5555-0127',
 ARRAY['olympic_lifting', 'strength_training', 'sports_performance'],
 '[{"name":"JAWA Coach Level 3","issuer":"Japan Weightlifting Association","year":2013}]'::jsonb,
 14,
 extensions.ST_MakePoint(139.6917, 35.6895)::extensions.geography,
 'Tokyo', 'JP',
 90.00, 'USD', true, true),

-- 28: Mind-body wellness, Bali
('00000000-0000-0000-0000-000000000028'::uuid,
 'Wayan Suryadi',
 'Holistic wellness trainer combining yoga, meditation, breathwork, and functional movement. Retreat-style training.',
 '+62-361-555-0128',
 ARRAY['yoga', 'meditation', 'flexibility', 'mobility'],
 '[{"name":"RYT-200","issuer":"Yoga Alliance","year":2018}]'::jsonb,
 6,
 extensions.ST_MakePoint(115.1889, -8.4095)::extensions.geography,
 'Bali', 'ID',
 40.00, 'USD', true, false),

-- 29: Strongman training, Reykjavik
('00000000-0000-0000-0000-000000000029'::uuid,
 'Bjorn Sigurdsson',
 'Strongman competitor and coach. Atlas stones, log press, deadlift. Training the next generation of Viking warriors.',
 '+354-555-0129',
 ARRAY['strongman', 'strength_training', 'powerlifting'],
 '[{"name":"NSCA-CSCS","issuer":"NSCA","year":2016}]'::jsonb,
 11,
 extensions.ST_MakePoint(-21.8174, 64.1466)::extensions.geography,
 'Reykjavik', 'IS',
 85.00, 'EUR', true, true),

-- 30: Climbing fitness, Denver
('00000000-0000-0000-0000-000000000030'::uuid,
 'Alex Rivera',
 'Rock climbing conditioning specialist. Training grip strength, flexibility, and endurance for climbers of all levels.',
 '+1-303-555-0130',
 ARRAY['climbing', 'functional_training', 'flexibility', 'core_training'],
 '[{"name":"NASM-CPT","issuer":"NASM","year":2020}]'::jsonb,
 4,
 extensions.ST_MakePoint(-104.9903, 39.7392)::extensions.geography,
 'Denver', 'US',
 75.00, 'USD', true, false),

-- 31: Weight loss + diabetes management, Houston
('00000000-0000-0000-0000-000000000031'::uuid,
 'Patricia Walker',
 'Specializing in weight loss for clients with Type 2 diabetes. Works closely with endocrinologists to create safe programs.',
 '+1-713-555-0131',
 ARRAY['weight_loss', 'nutrition', 'senior_fitness'],
 '[{"name":"ACE-CPT","issuer":"ACE","year":2015},{"name":"ACE Medical Exercise Specialist","issuer":"ACE","year":2017}]'::jsonb,
 9,
 extensions.ST_MakePoint(-95.3698, 29.7604)::extensions.geography,
 'Houston', 'US',
 90.00, 'USD', true, true),

-- 32: Postpartum recovery, San Francisco
('00000000-0000-0000-0000-000000000032'::uuid,
 'Rachel Kim',
 'Postpartum fitness specialist. Diastasis recti recovery, pelvic floor strengthening, and gradual return to exercise.',
 '+1-415-555-0132',
 ARRAY['postnatal', 'core_training', 'rehabilitation', 'pilates'],
 '[{"name":"NASM-CPT","issuer":"NASM","year":2018},{"name":"Pre/Postnatal Coach","issuer":"Girls Gone Strong","year":2020}]'::jsonb,
 5,
 extensions.ST_MakePoint(-122.4194, 37.7749)::extensions.geography,
 'San Francisco', 'US',
 110.00, 'USD', true, true),

-- 33: Budget trainer, Mexico City
('00000000-0000-0000-0000-000000000033'::uuid,
 'Luis Hernandez',
 'Affordable personal training for everyone. General fitness, weight loss, and muscle building. Group sessions available.',
 '+52-55-5555-0133',
 ARRAY['weight_loss', 'strength_training', 'cardio'],
 '[{"name":"CONADE Cert","issuer":"CONADE","year":2019}]'::jsonb,
 3,
 extensions.ST_MakePoint(-99.1332, 19.4326)::extensions.geography,
 'Mexico City', 'MX',
 20.00, 'USD', true, false),

-- 34: High-end luxury trainer, Beverly Hills
('00000000-0000-0000-0000-000000000034'::uuid,
 'Maximilian Stone',
 'Celebrity trainer. Private studio sessions with premium equipment. Holistic approach combining training, nutrition, and recovery.',
 '+1-310-555-0134',
 ARRAY['bodybuilding', 'nutrition', 'weight_loss', 'hiit'],
 '[{"name":"NASM-CPT","issuer":"NASM","year":2012},{"name":"NASM-CNC","issuer":"NASM","year":2014},{"name":"NASM-PES","issuer":"NASM","year":2015}]'::jsonb,
 14,
 extensions.ST_MakePoint(-118.4065, 34.0736)::extensions.geography,
 'Los Angeles', 'US',
 300.00, 'USD', true, true),

-- 35: Unavailable trainer, New York (testing availability filter)
('00000000-0000-0000-0000-000000000035'::uuid,
 'Derek Mitchell',
 'Currently on sabbatical. Normally specializes in strength training and athletic performance.',
 '+1-212-555-0135',
 ARRAY['strength_training', 'sports_performance'],
 '[{"name":"CSCS","issuer":"NSCA","year":2017}]'::jsonb,
 8,
 extensions.ST_MakePoint(-74.000, 40.730)::extensions.geography,
 'New York', 'US',
 100.00, 'USD', false, true),

-- 36: Unavailable trainer, London (testing availability filter)
('00000000-0000-0000-0000-000000000036'::uuid,
 'Sophie Turner',
 'On maternity leave. Specializes in HIIT and group fitness classes.',
 '+44-20-5555-0136',
 ARRAY['hiit', 'cardio', 'group_fitness'],
 '[{"name":"Level 3 PT","issuer":"Active IQ","year":2018}]'::jsonb,
 5,
 extensions.ST_MakePoint(-0.1000, 51.5200)::extensions.geography,
 'London', 'GB',
 55.00, 'GBP', false, false),

-- 37: Brand new trainer (0 experience), Austin
('00000000-0000-0000-0000-000000000037'::uuid,
 'Tyler Green',
 'Newly certified trainer eager to help you reach your fitness goals. Offering introductory rates.',
 '+1-512-555-0137',
 ARRAY['weight_loss', 'cardio'],
 '[{"name":"ACE-CPT","issuer":"ACE","year":2024}]'::jsonb,
 0,
 extensions.ST_MakePoint(-97.7431, 30.2672)::extensions.geography,
 'Austin', 'US',
 35.00, 'USD', true, false),

-- 38: Very experienced trainer, Sao Paulo
('00000000-0000-0000-0000-000000000038'::uuid,
 'Roberto Santos',
 'Veteran fitness professional with decades of experience. Has trained Olympic athletes and professional footballers.',
 '+55-11-5555-0138',
 ARRAY['sports_performance', 'strength_training', 'rehabilitation'],
 '[{"name":"CREF","issuer":"CONFEF","year":2005},{"name":"NSCA-CSCS","issuer":"NSCA","year":2008}]'::jsonb,
 20,
 extensions.ST_MakePoint(-46.6333, -23.5505)::extensions.geography,
 'Sao Paulo', 'BR',
 60.00, 'USD', true, true),

-- 39: Outdoor fitness, Cape Town
('00000000-0000-0000-0000-000000000039'::uuid,
 'Thabo Mbeki',
 'Outdoor boot camp specialist. Beach workouts, mountain trail runs, and park circuit training in beautiful Cape Town.',
 '+27-21-555-0139',
 ARRAY['bootcamp', 'cardio', 'functional_training', 'endurance'],
 '[{"name":"HFPA Cert","issuer":"HFPA","year":2019}]'::jsonb,
 5,
 extensions.ST_MakePoint(18.4241, -33.9249)::extensions.geography,
 'Cape Town', 'ZA',
 30.00, 'USD', true, true),

-- 40: Nutrition-only coach, Amsterdam
('00000000-0000-0000-0000-000000000040'::uuid,
 'Eva van der Berg',
 'Nutrition coach and meal planning specialist. No gym required — transform your body through food science.',
 '+31-20-555-0140',
 ARRAY['nutrition', 'weight_loss'],
 '[{"name":"Precision Nutrition L1","issuer":"Precision Nutrition","year":2020}]'::jsonb,
 3,
 extensions.ST_MakePoint(4.9041, 52.3676)::extensions.geography,
 'Amsterdam', 'NL',
 55.00, 'EUR', true, false),

-- 41: Elderly/balance specialist, Rome
('00000000-0000-0000-0000-000000000041'::uuid,
 'Giuseppe Rossi',
 'Geriatric fitness expert. Fall prevention, osteoporosis-safe exercises, and gentle strength training for seniors.',
 '+39-06-555-0141',
 ARRAY['senior_fitness', 'balance', 'mobility', 'rehabilitation'],
 '[{"name":"Laurea in Scienze Motorie","issuer":"Università di Roma","year":2008}]'::jsonb,
 17,
 extensions.ST_MakePoint(12.4964, 41.9028)::extensions.geography,
 'Rome', 'IT',
 45.00, 'EUR', true, true),

-- 42: Group HIIT, Seoul
('00000000-0000-0000-0000-000000000042'::uuid,
 'Ji-Yeon Park',
 'K-fitness HIIT instructor. High-energy group classes with K-pop music. Also offers private training.',
 '+82-2-5555-0142',
 ARRAY['hiit', 'dance_fitness', 'cardio', 'group_fitness'],
 '[{"name":"KATA Level 2","issuer":"Korea Athletic Trainers Association","year":2020}]'::jsonb,
 4,
 extensions.ST_MakePoint(126.9780, 37.5665)::extensions.geography,
 'Seoul', 'KR',
 50.00, 'USD', true, true),

-- 43: Mobility / flexibility, Barcelona
('00000000-0000-0000-0000-000000000043'::uuid,
 'Pablo Fernandez',
 'Mobility and flexibility coach. FRC (Functional Range Conditioning) certified. Fix your movement quality first.',
 '+34-93-555-0143',
 ARRAY['mobility', 'flexibility', 'posture_correction', 'rehabilitation'],
 '[{"name":"FRC Mobility Specialist","issuer":"Functional Anatomy Seminars","year":2019}]'::jsonb,
 6,
 extensions.ST_MakePoint(2.1734, 41.3851)::extensions.geography,
 'Barcelona', 'ES',
 60.00, 'EUR', true, true),

-- 44: Vegan fitness, Portland
('00000000-0000-0000-0000-000000000044'::uuid,
 'Sage Wilson',
 'Plant-based fitness coach. Proving you can build muscle and performance on a vegan diet. Training + nutrition plans.',
 '+1-503-555-0144',
 ARRAY['nutrition', 'strength_training', 'bodybuilding'],
 '[{"name":"NASM-CPT","issuer":"NASM","year":2019},{"name":"Plant-Based Nutrition Cert","issuer":"T. Colin Campbell Center","year":2020}]'::jsonb,
 5,
 extensions.ST_MakePoint(-122.6765, 45.5152)::extensions.geography,
 'Portland', 'US',
 75.00, 'USD', true, false),

-- 45: Kids fitness, Dubai
('00000000-0000-0000-0000-000000000045'::uuid,
 'Nadia Khoury',
 'Children and youth fitness specialist. Fun, age-appropriate programs for kids aged 6-16. Building healthy habits early.',
 '+971-4-555-0145',
 ARRAY['youth_fitness', 'functional_training', 'speed_agility'],
 '[{"name":"ACE Youth Fitness Specialist","issuer":"ACE","year":2019}]'::jsonb,
 7,
 extensions.ST_MakePoint(55.2800, 25.2200)::extensions.geography,
 'Dubai', 'AE',
 80.00, 'USD', true, true),

-- 46: Wheelchair basketball trainer, Toronto
('00000000-0000-0000-0000-000000000046'::uuid,
 'Maria Santos',
 'Adaptive sports and wheelchair basketball conditioning. Building strength, endurance, and competitive edge.',
 '+1-416-555-0146',
 ARRAY['adaptive_fitness', 'sports_performance', 'strength_training', 'cardio'],
 '[{"name":"CSEP-CPT","issuer":"CSEP","year":2017},{"name":"Adaptive Fitness Specialist","issuer":"ACSM","year":2019}]'::jsonb,
 8,
 extensions.ST_MakePoint(-79.3700, 43.6700)::extensions.geography,
 'Toronto', 'CA',
 75.00, 'CAD', true, true),

-- 47: Corporate wellness, Singapore
('00000000-0000-0000-0000-000000000047'::uuid,
 'Ryan Lim',
 'Corporate wellness consultant. Office ergonomics, desk stretches, lunch-hour workouts, and stress management programs.',
 '+65-5555-0147',
 ARRAY['corporate_wellness', 'posture_correction', 'yoga', 'meditation'],
 '[{"name":"ACE-CPT","issuer":"ACE","year":2017},{"name":"Corporate Wellness Cert","issuer":"NASM","year":2019}]'::jsonb,
 7,
 extensions.ST_MakePoint(103.8500, 1.2900)::extensions.geography,
 'Singapore', 'SG',
 120.00, 'USD', true, true),

-- 48: Parkour, Paris
('00000000-0000-0000-0000-000000000048'::uuid,
 'Lucas Martin',
 'Parkour and freerunning coach. Teaching movement skills, vaults, precision jumps, and flow. All levels welcome.',
 '+33-1-5555-0148',
 ARRAY['parkour', 'functional_training', 'calisthenics', 'mobility'],
 '[{"name":"BPJEPS APT","issuer":"French Ministry of Sports","year":2018}]'::jsonb,
 6,
 extensions.ST_MakePoint(2.3700, 48.8500)::extensions.geography,
 'Paris', 'FR',
 55.00, 'EUR', true, false),

-- 49: Unavailable, high rate, Tokyo
('00000000-0000-0000-0000-000000000049'::uuid,
 'Hiroshi Yamamoto',
 'Elite performance coach. Currently working exclusively with a professional sports team.',
 '+81-3-5555-0149',
 ARRAY['sports_performance', 'strength_training', 'speed_agility'],
 '[{"name":"JASA-AT","issuer":"Japan Sport Association","year":2012}]'::jsonb,
 18,
 extensions.ST_MakePoint(139.7000, 35.7000)::extensions.geography,
 'Tokyo', 'JP',
 250.00, 'USD', false, true),

-- 50: Multi-specialization, Berlin
('00000000-0000-0000-0000-000000000050'::uuid,
 'Katarina Muller',
 'Swiss-army-knife trainer. From yoga to powerlifting, rehabilitation to HIIT. Whatever your goal, I adapt.',
 '+49-30-555-0150',
 ARRAY['yoga', 'powerlifting', 'hiit', 'rehabilitation', 'nutrition', 'weight_loss', 'flexibility'],
 '[{"name":"DOSB Trainer B","issuer":"DOSB","year":2015},{"name":"RYT-200","issuer":"Yoga Alliance","year":2017},{"name":"Precision Nutrition L1","issuer":"Precision Nutrition","year":2019}]'::jsonb,
 10,
 extensions.ST_MakePoint(13.4050, 52.5200)::extensions.geography,
 'Berlin', 'DE',
 75.00, 'EUR', true, true);

-- ============================================================
-- Testimonials seed data
-- ============================================================
INSERT INTO public.testimonials (author_name, author_role, content, rating, is_featured, trainer_id)
VALUES
('Jessica Martinez', 'Lost 15kg in 4 months',
 'NextFit matched me with the perfect trainer for my weight loss journey. The Deep Search understood exactly what I needed — a patient coach who specializes in postpartum fitness.',
 5, true, (SELECT id FROM public.trainer_profiles WHERE display_name = 'Fatima Hassan')),

('David Chen', 'Marathon Runner',
 'I was looking for someone to help me train for my first marathon. Within seconds, NextFit found me a running specialist in my city. Best investment in my health ever.',
 5, true, NULL),

('Amara Okonkwo', 'Recovering from ACL Surgery',
 'After my knee surgery, I needed a rehabilitation specialist who understood my limitations. NextFit connected me with Emma in London and she has been incredible.',
 5, true, (SELECT id FROM public.trainer_profiles WHERE display_name = 'Emma Williams')),

('Ryan Brooks', 'Fitness Beginner',
 'As someone who had never stepped foot in a gym, I was intimidated. NextFit found me a beginner-friendly trainer who made the whole experience welcoming and fun.',
 4, true, NULL),

('Sophia Wagner', 'Yoga Enthusiast',
 'The platform recommended Priya for my yoga practice and it was a perfect match. Love the intelligent search feature!',
 5, false, (SELECT id FROM public.trainer_profiles WHERE display_name = 'Priya Patel')),

('Marcus Johnson', 'Bodybuilding Competitor',
 'Great platform for finding specialized trainers. Found an experienced bodybuilding coach quickly.',
 4, false, NULL);

-- ============================================================
-- Pricing plans seed data
-- ============================================================
INSERT INTO public.pricing_plans (name, display_name, description, price_monthly, price_yearly, currency, features, is_popular, sort_order)
VALUES
('basic', 'Basic', 'Get started with trainer discovery',
 0, 0, 'USD',
 '["10 Deep Search queries per month", "Browse trainer profiles", "View trainer ratings", "Email support"]'::jsonb,
 false, 0),

('premium', 'Premium', 'Everything you need to find and work with the best trainers',
 29.99, 299.99, 'USD',
 '["Unlimited Deep Search queries", "Direct trainer messaging", "Priority matching", "Booking & scheduling", "Workout plan sharing", "Priority support"]'::jsonb,
 true, 1),

('ultimate', 'Ultimate', 'For serious athletes and fitness enthusiasts',
 79.99, 799.99, 'USD',
 '["Everything in Premium", "AI-powered progress tracking", "Multi-trainer management", "Video consultations", "Nutrition plan integration", "Dedicated account manager", "24/7 phone support"]'::jsonb,
 false, 2);
