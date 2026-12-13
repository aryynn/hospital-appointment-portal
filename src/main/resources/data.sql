INSERT INTO doctors (name, specialization, department, availability, consultation_fee)
SELECT 'Dr. Meera Kulkarni', 'Cardiology', 'Heart Care', 'Mon-Fri 10:00-14:00', 500.00
WHERE NOT EXISTS (SELECT 1 FROM doctors WHERE name = 'Dr. Meera Kulkarni');

INSERT INTO doctors (name, specialization, department, availability, consultation_fee)
SELECT 'Dr. Rajesh Deshmukh', 'Orthopedics', 'Bone & Joint', 'Mon-Sat 11:00-16:00', 600.00
WHERE NOT EXISTS (SELECT 1 FROM doctors WHERE name = 'Dr. Rajesh Deshmukh');

INSERT INTO doctors (name, specialization, department, availability, consultation_fee)
SELECT 'Dr. Ananya Joshi', 'Dermatology', 'Skin Care', 'Tue-Sat 09:30-13:30', 450.00
WHERE NOT EXISTS (SELECT 1 FROM doctors WHERE name = 'Dr. Ananya Joshi');

INSERT INTO doctors (name, specialization, department, availability, consultation_fee)
SELECT 'Dr. Siddharth Nair', 'Neurology', 'Neurosciences', 'Mon-Fri 14:00-18:00', 750.00
WHERE NOT EXISTS (SELECT 1 FROM doctors WHERE name = 'Dr. Siddharth Nair');

INSERT INTO doctors (name, specialization, department, availability, consultation_fee)
SELECT 'Dr. PriyaPatil', 'Pediatrics', 'Child Care', 'Mon-Sat 09:00-13:00', 400.00
WHERE NOT EXISTS (SELECT 1 FROM doctors WHERE name = 'Dr. Priya Patil');

INSERT INTO doctors (name, specialization, department, availability, consultation_fee)
SELECT 'Dr. Amitabh Verma', 'General Medicine', 'Outpatient Care', 'Mon-Sat 10:00-17:00', 350.00
WHERE NOT EXISTS (SELECT 1 FROM doctors WHERE name = 'Dr. Amitabh Verma');

INSERT INTO doctors (name, specialization, department, availability, consultation_fee)
SELECT 'Dr. Kavita Iyer', 'Gynecology', 'Women Health', 'Mon-Fri 11:00-15:00', 550.00
WHERE NOT EXISTS (SELECT 1 FROM doctors WHERE name = 'Dr. Kavita Iyer');

INSERT INTO doctors (name, specialization, department, availability, consultation_fee)
SELECT 'Dr. Rohan Malhotra', 'ENT', 'Ear Nose Throat', 'Tue-Sat 15:00-19:00', 450.00
WHERE NOT EXISTS (SELECT 1 FROM doctors WHERE name = 'Dr. Rohan Malhotra');

INSERT INTO doctors (name, specialization, department, availability, consultation_fee)
SELECT 'Dr. Neha Gokhale', 'Ophthalmology', 'Eye Care', 'Mon-Fri 10:30-14:30', 500.00
WHERE NOT EXISTS (SELECT 1 FROM doctors WHERE name = 'Dr. Neha Gokhale');

INSERT INTO doctors (name, specialization, department, availability, consultation_fee)
SELECT 'Dr.Vikramaditya Rao', 'Gastroenterology', 'Digestive Health', 'Wed-Sat 12:00-16:00', 650.00
WHERE NOT EXISTS (SELECT 1 FROM doctors WHERE name = 'Dr. Vikramaditya Rao');
