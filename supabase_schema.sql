-- FitzarBD: Supabase > SQL Editor e paste kore Run korun
create table profiles(
 id uuid primary key default auth.uid() references auth.users on delete cascade,
 name text not null, gender text, age int, height_cm numeric, weight_kg numeric,
 goal text, kcal_target int, protein_target int, created_at timestamptz default now());
create table foods(id serial primary key, name_bn text not null, name_en text not null, serving text, kcal numeric, protein numeric, carb numeric, fat numeric);
create table exercises(id serial primary key, name_bn text not null, name_en text not null, muscle text);
create table workout_logs(id bigserial primary key, user_id uuid not null default auth.uid() references auth.users on delete cascade, day date not null default current_date, exercise_id int references exercises, sets int, reps int, weight_kg numeric default 0);
create table meal_logs(id bigserial primary key, user_id uuid not null default auth.uid() references auth.users on delete cascade, day date not null default current_date, food_id int references foods, qty numeric default 1);
create table measurements(id bigserial primary key, user_id uuid not null default auth.uid() references auth.users on delete cascade, day date not null default current_date, weight_kg numeric, waist_in numeric, unique(user_id, day));
create index on workout_logs(user_id, day);
create index on meal_logs(user_id, day);

alter table profiles enable row level security;
alter table foods enable row level security;
alter table exercises enable row level security;
alter table workout_logs enable row level security;
alter table meal_logs enable row level security;
alter table measurements enable row level security;
create policy own on profiles for all using (id = auth.uid()) with check (id = auth.uid());
create policy own on workout_logs for all using (user_id = auth.uid()) with check (user_id = auth.uid());
create policy own on meal_logs for all using (user_id = auth.uid()) with check (user_id = auth.uid());
create policy own on measurements for all using (user_id = auth.uid()) with check (user_id = auth.uid());
create policy read_all on foods for select using (true);
create policy read_all on exercises for select using (true);

-- Khabar: ANUMANIK (approximate) maan. Chharar age nijer moto verify korun.
insert into foods(name_bn,name_en,serving,kcal,protein,carb,fat) values
('ভাত','Rice','১ কাপ রান্না করা',200,4,44,0.4),
('রুটি','Roti','১টি',110,3.5,22,1),
('পরোটা','Porota','১টি',260,5,32,12),
('মসুর ডাল','Dal','১ বাটি',140,9,22,2),
('সিদ্ধ ডিম','Boiled egg','১টি',78,6,0.6,5),
('ডিম ভাজি','Omelette','১টি',120,7,1,10),
('মুরগির তরকারি','Chicken curry','১ পিস + ঝোল',190,20,3,11),
('গ্রিল মুরগির বুক','Grilled chicken breast','১০০ গ্রাম',165,31,0,3.6),
('রুই মাছ','Rui fish curry','১ পিস',150,16,2,8),
('ইলিশ মাছ','Ilish','১ পিস',230,17,0,18),
('গরুর মাংস','Beef curry','১০০ গ্রাম',250,22,3,17),
('খিচুড়ি','Khichuri','১ প্লেট',350,12,55,8),
('আলু ভর্তা','Alu bhorta','১ সার্ভিং',120,2,20,4),
('মিক্স সবজি','Mixed vegetables','১ বাটি',90,3,10,4),
('শাক ভাজি','Shak bhaji','১ বাটি',70,3,6,4),
('দই','Doi','১ বাটি',90,4,10,4),
('দুধ','Milk','১ গ্লাস',150,8,12,8),
('কলা','Banana','১টি',105,1.3,27,0.4),
('ওটস','Oats','১ বাটি রান্না করা',160,6,28,3),
('চিনাবাদাম','Peanuts','৩০ গ্রাম',170,7,5,14),
('বিরিয়ানি','Biryani','১ প্লেট',490,20,60,18),
('ছোলা বুট','Chola boot','১ বাটি',210,11,35,3),
('হুই প্রোটিন','Whey protein','১ স্কুপ',120,24,3,1.5);
insert into exercises(name_bn,name_en,muscle) values
('স্কোয়াট','Squat','পা'),('লেগ প্রেস','Leg Press','পা'),('রোমানিয়ান ডেডলিফট','Romanian Deadlift','পা'),
('বেঞ্চ প্রেস','Bench Press','বুক'),('ইনক্লাইন ডাম্বেল প্রেস','Incline Dumbbell Press','বুক'),('পুশ-আপ','Push-up','বুক'),
('ওভারহেড প্রেস','Overhead Press','কাঁধ'),('ল্যাটারাল রেইজ','Lateral Raise','কাঁধ'),
('ল্যাট পুলডাউন','Lat Pulldown','পিঠ'),('সিটেড রো','Seated Row','পিঠ'),
('বাইসেপ কার্ল','Bicep Curl','হাত'),('ট্রাইসেপ পুশডাউন','Triceps Pushdown','হাত'),
('প্ল্যাঙ্ক (সেকেন্ড)','Plank','পেট'),('ক্রাঞ্চ','Crunch','পেট');
