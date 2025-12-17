create  database hospital
create table insurance (
    insuranceid int primary key check (insuranceid > 0),
    insuranceprovider varchar(100) not null,
    policynumber varchar(50) unique not null,
    coveragedetails text
);

create table emergencycontact (
    contactid int primary key check (contactid > 0),
    contactname varchar(100) not null,
    relationship varchar(50) not null,
    phonenumber varchar(15) not null unique
);


create table department (
    departmentid int primary key check (departmentid > 0),
    departmentname varchar(100) not null unique
);

create table supplier (
    supplierid int primary key check (supplierid > 0),
    suppliername varchar(100) not null,
    contactperson varchar(100) not null,
    phonenumber varchar(15) not null unique,
    email varchar(100) unique
);

create table labtest (
    labtestid int primary key check (labtestid > 0),
    testname varchar(100) not null unique,
    testdescription text,
    cost decimal(10,2) check (cost >= 0)
);

create table internshipprogram (
    programid int primary key check (programid > 0),
    programname varchar(100) not null unique,
    duration varchar(50) not null,
    description text
);


create table doctor (
    doctorid int primary key check (doctorid > 0),
    firstname varchar(50) not null,
    lastname varchar(50) not null,
    specialization varchar(100) not null,
    departmentid int not null,
    phonenumber varchar(15) unique not null,
    email varchar(100) unique not null,
    foreign key (departmentid) references department(departmentid)
);

CREATE TABLE patient (
    patientid INT PRIMARY KEY CHECK (patientid > 0),
    firstname VARCHAR(50) NOT NULL,
    lastname VARCHAR(50) NOT NULL,
    dateofbirth DATE NOT NULL CHECK (dateofbirth < GETDATE()),
    gender CHAR(1) CHECK (gender IN ('m', 'f', 'o')),
    phonenumber VARCHAR(20) UNIQUE NOT NULL,
    address VARCHAR(255) NOT NULL,
    insuranceid INT NULL,
    emergencycontactid INT NULL,
    FOREIGN KEY (insuranceid) REFERENCES insurance(insuranceid) ON DELETE SET NULL,
    FOREIGN KEY (emergencycontactid) REFERENCES emergencycontact(contactid) ON DELETE SET NULL
);


create table equipment (
    equipmentid int primary key check (equipmentid > 0),
    equipmentname varchar(100) not null unique,
    supplierid int not null,
    purchasedate date not null,
    warrantyperiod int check (warrantyperiod >= 0),
    status varchar(50) check (status in ('operational', 'under maintenance', 'out of service')),
    foreign key (supplierid) references supplier(supplierid)
);

create table staff (
    staffid int primary key check (staffid > 0),
    firstname varchar(50) not null,
    lastname varchar(50) not null,
    role varchar(50) not null,
    departmentid int not null,
    phonenumber varchar(15) unique not null,
    email varchar(100) unique not null,
    foreign key (departmentid) references department(departmentid)
);


create table appointment (
    appointmentid int primary key check (appointmentid > 0),
    patientid int not null,
    doctorid int not null,
    appointmentdate date not null check (appointmentdate >= getdate()),
    appointmenttime time not null,
    status varchar(20) check (status in ('scheduled', 'completed', 'canceled')),
    foreign key (patientid) references patient(patientid),
    foreign key (doctorid) references doctor(doctorid)
);

create table prescription (
    prescriptionid int primary key check (prescriptionid > 0),
    patientid int not null,
    doctorid int not null,
    medicationname varchar(100) not null,
    dosageinstructions text not null,
    prescriptiondate date not null check (prescriptiondate <= getdate()),
    foreign key (patientid) references patient(patientid),
    foreign key (doctorid) references doctor(doctorid)
);


create table labresult (
    labresultid int primary key check (labresultid > 0),
    patientid int not null,
    doctorid int not null,
    labtestid int not null,
    resultdate date not null check (resultdate <= getdate()),
    resultdetails text not null,
    foreign key (patientid) references patient(patientid),
    foreign key (doctorid) references doctor(doctorid),
    foreign key (labtestid) references labtest(labtestid)
);

create table payment (
    paymentid int primary key check (paymentid > 0),
    patientid int not null,
    amount decimal(10,2) check (amount >= 0),
    paymentdate date not null check (paymentdate <= getdate()),
    paymentmethod varchar(50) check (paymentmethod in ('cash', 'credit card', 'insurance', 'online')),
    paymentstatus varchar(20) check (paymentstatus in ('pending', 'completed', 'failed')),
    foreign key (patientid) references patient(patientid)
);

create table surgery (
    surgeryid int primary key check (surgeryid > 0),
    patientid int not null,
    doctorid int not null,
    surgerydate date not null check (surgerydate >= getdate()),
    surgerytype varchar(100) not null,
    surgerydetails text not null,
    foreign key (patientid) references patient(patientid),
    foreign key (doctorid) references doctor(doctorid)
);

create table medicalhistory (
    historyid int primary key check (historyid > 0),
    patientid int not null,
    diagnosis text not null,
    treatmenthistory text,
    allergydetails text,
    foreign key (patientid) references patient(patientid)
);

create table dietrecommendation (
    recommendationid int primary key check (recommendationid > 0),
    patientid int not null,
    dietplan text not null,
    assignedby varchar(100) not null,
    assigneddate date not null check (assigneddate <= getdate()),
    foreign key (patientid) references patient(patientid)
);

create table intern (
    internid int primary key check (internid > 0),
    firstname varchar(50) not null,
    lastname varchar(50) not null,
    university varchar(100) not null,
    degreeprogram varchar(100) not null,
    startdate date not null,
    enddate date not null ,
    email varchar(100) unique not null,
    phonenumber varchar(15) unique not null
);

create table internassignment (
    assignmentid int primary key check (assignmentid > 0),
    internid int not null,
    programid int not null,
    departmentid int not null,
    supervisorid int not null,
    assignmentdate date not null check (assignmentdate <= getdate()),
    foreign key (internid) references intern(internid),
    foreign key (programid) references internshipprogram(programid),
    foreign key (departmentid) references department(departmentid),
    foreign key (supervisorid) references staff(staffid)
);

create table onlineappointment (
    onlineappointmentid int primary key check (onlineappointmentid > 0),
    patientid int not null,
    doctorid int not null,
    appointmentdate date not null check (appointmentdate >= getdate()),
    appointmenttime time not null,
    status varchar(20) check (status in ('scheduled', 'completed', 'canceled')),
    paymentid int,
    foreign key (patientid) references patient(patientid),
    foreign key (doctorid) references doctor(doctorid),
    foreign key (paymentid) references payment(paymentid) on delete set null
);
 
create table consultationlink(
    linkid int primary key check (linkid > 0),
    onlineappointmentid int not null,
    meetingurl varchar(255) not null unique,
    accesscode varchar(50) not null,
    foreign key (onlineappointmentid) references onlineappointment(onlineappointmentid)
);


CREATE TABLE genetic_report (
    report_id INT PRIMARY KEY,
    patient_id INT,
    test_name VARCHAR(100),
    test_date DATE,
    findings TEXT,
    FOREIGN KEY (patient_id) REFERENCES patient(patientid)
);

CREATE TABLE genetic_risk_prediction (
    prediction_id INT PRIMARY KEY,
    report_id INT,
    genetic_condition VARCHAR(100),
    risk_level VARCHAR(50),  -- (e.g., Low, Moderate, High)
    genetic_marker VARCHAR(100), -- (e.g., Specific gene mutations)
    predicted_by VARCHAR(100), -- (e.g., AI System, Geneticist)
    prediction_date DATE,
    FOREIGN KEY (report_id) REFERENCES genetic_report(report_id)
);



INSERT INTO insurance (insuranceid, insuranceprovider, policynumber, coveragedetails) VALUES
(1, 'Aetna', 'POL10001', 'Comprehensive health insurance covering hospitalization and outpatient care.'),
(2, 'Blue Cross', 'POL10002', 'Dental and vision coverage included in the premium plan.'),
(3, 'Cigna', 'POL10003', 'Covers pre-existing conditions and wellness programs.'),
(4, 'UnitedHealthcare', 'POL10004', 'Offers family and individual plans with flexible premiums.'),
(5, 'MetLife', 'POL10005', 'Life insurance with accidental death benefits.'),
(6, 'Allstate', 'POL10006', 'Auto insurance with roadside assistance and collision coverage.'),
(7, 'State Farm', 'POL10007', 'Comprehensive home insurance with natural disaster protection.'),
(8, 'Progressive', 'POL10008', 'Flexible car insurance policies with multi-car discounts.'),
(9, 'GEICO', 'POL10009', 'Affordable auto insurance with theft protection.'),
(10, 'Nationwide', 'POL10010', 'Farm and ranch insurance with livestock coverage.'),
(11, 'Liberty Mutual', 'POL10011', 'Fire and flood protection for residential properties.'),
(12, 'Travelers', 'POL10012', 'Travel insurance covering trip cancellations and medical emergencies.'),
(13, 'Humana', 'POL10013', 'Medicare advantage plans with prescription drug coverage.'),
(14, 'Prudential', 'POL10014', 'Retirement life insurance with annuities.'),
(15, 'Guardian', 'POL10015', 'Long-term disability and supplemental health coverage.'),
(16, 'Zurich', 'POL10016', 'Business liability insurance covering operational risks.'),
(17, 'Chubb', 'POL10017', 'High-value home insurance with global coverage.'),
(18, 'Farmers', 'POL10018', 'Farm property and crop insurance policies.'),
(19, 'The Hartford', 'POL10019', 'Workers’ compensation insurance for small businesses.'),
(20, 'AXA', 'POL10020', 'International health insurance with global access.'),
(21, 'AIG', 'POL10021', 'Corporate liability insurance for financial institutions.'),
(22, 'TIAA', 'POL10022', 'Retirement and pension insurance for educators.'),
(23, 'New York Life', 'POL10023', 'Whole life insurance with cash value accumulation.'),
(24, 'Mutual of Omaha', 'POL10024', 'Supplemental Medicare insurance for seniors.'),
(25, 'MassMutual', 'POL10025', 'Financial advisory and life insurance services.'),
(26, 'USAA', 'POL10026', 'Specialized auto and home insurance for military families.'),
(27, 'Everest Re', 'POL10027', 'Reinsurance policies covering catastrophic losses.'),
(28, 'CNA Financial', 'POL10028', 'Business property insurance with cyber liability add-ons.'),
(29, 'Principal', 'POL10029', 'Group health insurance plans for employers.'),
(30, 'Pacific Life', 'POL10030', 'Life and annuity insurance with investment options.'),
(31, 'Allianz', 'POL10031', 'Worldwide travel and medical emergency coverage.'),
(32, 'Westfield', 'POL10032', 'Auto and business insurance tailored for small enterprises.'),
(33, 'Hiscox', 'POL10033', 'Specialized insurance for IT and creative professionals.'),
(34, 'Berkshire Hathaway', 'POL10034', 'Umbrella insurance with excess liability protection.'),
(35, 'Markel', 'POL10035', 'Equestrian insurance covering horse ownership and events.'),
(36, 'RLI', 'POL10036', 'Personal umbrella liability insurance.'),
(37, 'Arch Insurance', 'POL10037', 'Surety bonds and professional indemnity policies.'),
(38, 'AmTrust', 'POL10038', 'Workers’ compensation solutions for small businesses.'),
(39, 'SafeAuto', 'POL10039', 'Affordable minimum-coverage auto insurance.'),
(40, 'Aspen Insurance', 'POL10040', 'Marine and aviation insurance policies.'),
(41, 'Sentry', 'POL10041', 'Insurance for trucking and transportation businesses.'),
(42, 'Great American', 'POL10042', 'Specialty property and casualty insurance.'),
(43, 'Tokio Marine', 'POL10043', 'Japanese multinational insurance policies.'),
(44, 'Hannover Re', 'POL10044', 'Global reinsurance solutions.'),
(45, 'Fairfax Financial', 'POL10045', 'Canadian-based diversified insurance holdings.'),
(46, 'Scor SE', 'POL10046', 'Life and health reinsurance coverage.'),
(47, 'Beazley', 'POL10047', 'Cybersecurity and data breach insurance.'),
(48, 'RenaissanceRe', 'POL10048', 'Property and casualty reinsurance.'),
(49, 'WR Berkley', 'POL10049', 'Insurance solutions for niche markets.'),
(50, 'American Family', 'POL10050', 'Home and renters insurance with bundle discounts.');

select * from insurance



INSERT INTO emergencycontact (contactid, contactname, relationship, phonenumber) VALUES
(101, 'Rajesh Kumar', 'Father', '+919812345001'),
(102, 'Sunita Sharma', 'Mother', '+919812345002'),
(103, 'Amit Verma', 'Brother', '+919812345003'),
(104, 'Priya Singh', 'Sister', '+919812345004'),
(105, 'Vikram Mehta', 'Spouse', '+919812345005'),
(106, 'Neha Joshi', 'Friend', '+919812345006'),
(107, 'Arun Patel', 'Uncle', '+919812345007'),
(108, 'Kavita Nair', 'Aunt', '+919812345008'),
(109, 'Sanjay Reddy', 'Cousin', '+919812345009'),
(110, 'Meera Desai', 'Grandmother', '+919812345010'),
(111, 'Ramesh Iyer', 'Grandfather', '+919812345011'),
(112, 'Anjali Pandey', 'Neighbor', '+919812345012'),
(113, 'Karan Malhotra', 'Colleague', '+919812345013'),
(114, 'Sneha Kapoor', 'Best Friend', '+919812345014'),
(115, 'Mahesh Yadav', 'Father-in-Law', '+919812345015'),
(116, 'Pooja Chauhan', 'Mother-in-Law', '+919812345016'),
(117, 'Rohit Saxena', 'Brother-in-Law', '+919812345017'),
(118, 'Divya Mishra', 'Sister-in-Law', '+919812345018'),
(119, 'Manoj Tiwari', 'Boss', '+919812345019'),
(120, 'Ritika Agarwal', 'Co-worker', '+919812345020'),
(121, 'Harish Nanda', 'Friend', '+919812345021'),
(122, 'Swati Bansal', 'Neighbor', '+919812345022'),
(123, 'Krishna Dutta', 'Son', '+919812345023'),
(124, 'Aaradhya Ghosh', 'Daughter', '+919812345024'),
(125, 'Yashwant Pillai', 'Nephew', '+919812345025'),
(126, 'Tanvi Kulkarni', 'Niece', '+919812345026'),
(127, 'Suresh Menon', 'Grandson', '+919812345027'),
(128, 'Vidya Rao', 'Granddaughter', '+919812345028'),
(129, 'Aditya Bhatt', 'Family Friend', '+919812345029'),
(130, 'Pallavi Trivedi', 'Roommate', '+919812345030'),
(131, 'Anirudh Sen', 'Mentor', '+919812345031'),
(132, 'Suhana Pathak', 'Pastor', '+919812345032'),
(133, 'Nikhil Sharma', 'Teammate', '+919812345033'),
(134, 'Gayatri Jain', 'Therapist', '+919812345034'),
(135, 'Udayan Ramesh', 'Cousin', '+919812345035'),
(136, 'Radhika Iyengar', 'Godparent', '+919812345036'),
(137, 'Sandeep Shetty', 'Legal Guardian', '+919812345037'),
(138, 'Ishita Chawla', 'Sponsor', '+919812345038'),
(139, 'Kabir Luthra', 'Coach', '+919812345039'),
(140, 'Tara Krishnan', 'Landlord', '+919812345040'),
(141, 'Arvind Saha', 'Spiritual Advisor', '+919812345041'),
(142, 'Meenal Dey', 'Teacher', '+919812345042'),
(143, 'Deepak Anand', 'Caretaker', '+919812345043'),
(144, 'Anushka Goel', 'Tutor', '+919812345044'),
(145, 'Varun Batra', 'Best Friend', '+919812345045'),
(146, 'Shruti Das', 'Medical Proxy', '+919812345046'),
(147, 'Rajiv Nambiar', 'Emergency Contact', '+919812345047'),
(148, 'Bhavana Menon', 'Trusted Friend', '+919812345048'),
(149, 'Suraj Chatterjee', 'Volunteer', '+919812345049'),
(150, 'Malini Acharya', 'Civic Leader', '+919812345050');

select * from emergencycontact


INSERT INTO department (departmentid, departmentname) VALUES
(201, 'Cardiology'),
(202, 'Neurology'),
(203, 'Orthopedics'),
(204, 'Pediatrics'),
(205, 'Oncology'),
(206, 'Radiology'),
(207, 'Dermatology'),
(208, 'Gastroenterology'),
(209, 'Pulmonology'),
(210, 'Nephrology'),
(211, 'Endocrinology'),
(212, 'Hematology'),
(213, 'Urology'),
(214, 'Ophthalmology'),
(215, 'ENT (Otorhinolaryngology)'),
(216, 'Rheumatology'),
(217, 'Psychiatry'),
(218, 'General Surgery'),
(219, 'Plastic Surgery'),
(220, 'Anesthesiology'),
(221, 'Gynecology'),
(222, 'Obstetrics'),
(223, 'Physical Therapy'),
(224, 'Sports Medicine'),
(225, 'Emergency Medicine'),
(226, 'Infectious Diseases'),
(227, 'Geriatrics'),
(228, 'Immunology'),
(229, 'Toxicology'),
(230, 'Palliative Care'),
(231, 'Allergy & Immunology'),
(232, 'Medical Genetics'),
(233, 'Pathology'),
(234, 'Nuclear Medicine'),
(235, 'Forensic Medicine'),
(236, 'Sleep Medicine'),
(237, 'Clinical Pharmacology'),
(238, 'Pain Management'),
(239, 'Transplant Surgery'),
(240, 'Vascular Surgery'),
(241, 'Hepatology'),
(242, 'Rehabilitation Medicine'),
(243, 'Occupational Medicine'),
(244, 'Aerospace Medicine'),
(245, 'Community Medicine'),
(246, 'Public Health'),
(247, 'Biotechnology Research'),
(248, 'Homeopathy'),
(249, 'Ayurveda'),
(250, 'Unani Medicine');

select * from department


INSERT INTO supplier (supplierid, suppliername, contactperson, phonenumber, email) VALUES
(301, 'MediCare Supplies', 'Rajesh Kumar', '+91-9876543201', 'rajesh@medicare.com'),
(302, 'LifeLine Distributors', 'Anita Sharma', '+91-9823456781', 'anita@lifeline.com'),
(303, 'Apollo Pharma', 'Vikram Verma', '+91-9854321982', 'vikram@apollopharma.com'),
(304, 'HealthPlus Equipments', 'Neha Kapoor', '+91-9812345673', 'neha@healthplus.com'),
(305, 'Sunrise Medical', 'Amit Malhotra', '+91-9845673214', 'amit@sunrisemed.com'),
(306, 'Wellness Solutions', 'Pooja Singh', '+91-9834567895', 'pooja@wellness.com'),
(307, 'Globe Pharma', 'Rohan Mehta', '+91-9821675436', 'rohan@globepharma.com'),
(308, 'CareFirst Distributors', 'Simran Kaur', '+91-9867543217', 'simran@carefirst.com'),
(309, 'VitalMed Supply', 'Manoj Gupta', '+91-9813456789', 'manoj@vitalmed.com'),
(310, 'MedEase Solutions', 'Alok Jain', '+91-9876123450', 'alok@medease.com'),
(311, 'TruHealth Systems', 'Sanjay Chawla', '+91-9843216783', 'sanjay@truhealth.com'),
(312, 'GreenMed Pharma', 'Kiran Rao', '+91-9832176546', 'kiran@greenmed.com'),
(313, 'SafeCare Equipments', 'Rashmi Agarwal', '+91-9875432168', 'rashmi@safecare.com'),
(314, 'Pioneer Healthcare', 'Deepak Joshi', '+91-9821345675', 'deepak@pioneerhealth.com'),
(315, 'Horizon Medicals', 'Sneha Roy', '+91-9812765438', 'sneha@horizonmed.com'),
(316, 'MediTrust Supplies', 'Arun Saxena', '+91-9854673219', 'arun@meditrust.com'),
(317, 'FuturePharm', 'Priya Menon', '+91-9813476592', 'priya@futurepharm.com'),
(318, 'Guardian Health', 'Suresh Nair', '+91-9823765415', 'suresh@guardianhealth.com'),
(319, 'CureWell Equipments', 'Anil Desai', '+91-9845678913', 'anil@curewell.com'),
(320, 'Essential Med', 'Kavita Shetty', '+91-9834562176', 'kavita@essentialmed.com'),
(321, 'SwiftMed Solutions', 'Yash Goyal', '+91-9812346582', 'yash@swiftmed.com'),
(322, 'SunMed Distributors', 'Meera Reddy', '+91-9876541234', 'meera@sunmed.com'),
(323, 'Nova Healthcare', 'Ashok Tiwari', '+91-9821567897', 'ashok@novahealth.com'),
(324, 'Elite Pharma', 'Tina Dsouza', '+91-9813456723', 'tina@elitepharma.com'),
(325, 'BestCare Medicals', 'Gaurav Bhatt', '+91-9845671236', 'gaurav@bestcare.com'),
(326, 'WellMed Equipments', 'Divya Nambiar', '+91-9821345671', 'divya@wellmed.com'),
(327, 'SureHealth Supplies', 'Mukesh Yadav', '+91-9834765129', 'mukesh@surehealth.com'),
(328, 'TrustMed Distributors', 'Aparna Rao', '+91-9845612372', 'aparna@trustmed.com'),
(329, 'NeoCare Pharma', 'Vineet Singh', '+91-9812345674', 'vineet@neocare.com'),
(330, 'SilverLine Med', 'Sonia Kapoor', '+91-9876123547', 'sonia@silverlinemed.com'),
(331, 'CarePoint Equipments', 'Rahul Anand', '+91-9845678193', 'rahul@carepoint.com'),
(332, 'HealthEdge Supplies', 'Pankaj Mishra', '+91-9834672191', 'pankaj@healthedge.com'),
(333, 'Lifecare Pharma', 'Shreya Chatterjee', '+91-9812765492', 'shreya@lifecare.com'),
(334, 'ReliableMed Distributors', 'Nitin Shukla', '+91-9821346596', 'nitin@reliablemed.com'),
(335, 'Zenith Healthcare', 'Ananya Das', '+91-9812346989', 'ananya@zenithhealth.com'),
(336, 'ProMed Solutions', 'Ravi Bansal', '+91-9845612395', 'ravi@promed.com'),
(337, 'OmniCare Pharma', 'Swati Sharma', '+91-9834568796', 'swati@omnicare.com'),
(338, 'Everest Med Supplies', 'Arvind Nair', '+91-9812346572', 'arvind@everestmed.com'),
(339, 'GoodHealth Equipments', 'Neelam Kapoor', '+91-9876541275', 'neelam@goodhealth.com'),
(340, 'MediGen Pharma', 'Rohit Chandra', '+91-9823456794', 'rohit@medigen.com'),
(341, 'SuperCare Supplies', 'Megha Verma', '+91-9812765439', 'megha@supercare.com'),
(342, 'TrustWell Equipments', 'Sandeep Pillai', '+91-9845672135', 'sandeep@trustwell.com'),
(343, 'BioMed Pharma', 'Vandana Yadav', '+91-9823456783', 'vandana@biomed.com'),
(344, 'Nurture Health', 'Kishore Patil', '+91-9812345671', 'kishore@nurturehealth.com'),
(345, 'Infinity Pharma', 'Priyanka Saxena', '+91-9876543126', 'priyanka@infinitypharma.com'),
(346, 'NextGen Med', 'Akhil Reddy', '+91-9823456713', 'akhil@nextgenmed.com'),
(347, 'Astra Medicals', 'Shalini Gupta', '+91-9812765984', 'shalini@astra.com'),
(348, 'Summit Healthcare', 'Vikas Aggarwal', '+91-9845678916', 'vikas@summithealth.com'),
(349, 'RapidMed Solutions', 'Niharika Joshi', '+91-9834678927', 'niharika@rapidmed.com'),
(350, 'Pulse Pharma', 'Ajay Sharma', '+91-9812765941', 'ajay@pulsepharma.com');

select * from supplier


INSERT INTO labtest (labtestid, testname, testdescription, cost) VALUES
(401, 'Complete Blood Count (CBC)', 'Measures different components of blood including RBC, WBC, and platelets.', 500.00),
(402, 'Lipid Profile', 'Checks cholesterol levels including HDL, LDL, and triglycerides.', 800.00),
(403, 'Liver Function Test (LFT)', 'Assesses liver health by measuring enzymes and proteins.', 900.00),
(404, 'Kidney Function Test (KFT)', 'Evaluates kidney function by measuring creatinine, urea, and other markers.', 850.00),
(405, 'Thyroid Profile (T3, T4, TSH)', 'Examines thyroid hormone levels for thyroid disorders.', 950.00),
(406, 'Fasting Blood Sugar (FBS)', 'Measures blood glucose levels after fasting for 8 hours.', 300.00),
(407, 'Postprandial Blood Sugar (PPBS)', 'Checks blood sugar levels 2 hours after a meal.', 350.00),
(408, 'HbA1c (Glycated Hemoglobin)', 'Indicates average blood sugar levels over the past 3 months.', 700.00),
(409, 'Vitamin D Test', 'Measures vitamin D levels for bone health assessment.', 1200.00),
(410, 'Vitamin B12 Test', 'Determines vitamin B12 levels for nerve and blood cell health.', 1100.00),
(411, 'Electrolyte Panel', 'Analyzes sodium, potassium, chloride, and bicarbonate levels.', 750.00),
(412, 'Calcium Test', 'Measures calcium levels for bone and heart health.', 500.00),
(413, 'Iron Studies', 'Assesses iron levels to detect anemia or iron overload.', 950.00),
(414, 'C-Reactive Protein (CRP)', 'Detects inflammation in the body.', 1000.00),
(415, 'Erythrocyte Sedimentation Rate (ESR)', 'Measures inflammation by detecting red blood cell sedimentation.', 450.00),
(416, 'Rheumatoid Factor (RF) Test', 'Helps diagnose rheumatoid arthritis.', 1100.00),
(417, 'Uric Acid Test', 'Evaluates uric acid levels to diagnose gout.', 600.00),
(418, 'Dengue NS1 Antigen Test', 'Detects dengue virus infection in early stages.', 1500.00),
(419, 'Malaria Parasite Test', 'Identifies malaria-causing parasites in blood.', 1300.00),
(420, 'HIV 1 & 2 Test', 'Detects antibodies to HIV-1 and HIV-2.', 1800.00),
(421, 'Hepatitis B Surface Antigen (HBsAg)', 'Tests for hepatitis B infection.', 1700.00),
(422, 'Hepatitis C Virus (HCV) Test', 'Detects hepatitis C infection.', 1900.00),
(423, 'Tuberculosis (TB) Test', 'Diagnoses tuberculosis infection.', 1500.00),
(424, 'Stool Routine & Microscopy', 'Examines stool for infections, parasites, and other abnormalities.', 700.00),
(425, 'Urine Routine & Microscopy', 'Analyzes urine for infections, kidney disease, and diabetes.', 500.00),
(426, 'Prostate-Specific Antigen (PSA) Test', 'Screens for prostate cancer.', 2000.00),
(427, 'Pregnancy Test (hCG)', 'Detects human chorionic gonadotropin (hCG) hormone in blood.', 400.00),
(428, 'PAP Smear Test', 'Detects cervical cancer or infections.', 1500.00),
(429, 'Hormone Panel (FSH, LH, Prolactin)', 'Evaluates hormone levels in women and men.', 1800.00),
(430, 'Testosterone Test', 'Measures testosterone levels in blood.', 1000.00),
(431, 'D-Dimer Test', 'Assesses risk of blood clotting disorders.', 2200.00),
(432, 'Coagulation Profile (PT, INR, APTT)', 'Examines blood clotting ability.', 1600.00),
(433, 'Allergy Panel (Food & Airborne)', 'Identifies common food and environmental allergens.', 2500.00),
(434, 'Blood Culture Test', 'Detects bacterial infections in the blood.', 1800.00),
(435, 'Bone Marrow Test', 'Evaluates bone marrow health for blood disorders.', 3500.00),
(436, 'Genetic Testing for Cancer Risk', 'Analyzes genetic predisposition for certain cancers.', 5000.00),
(437, 'HLA Typing', 'Determines tissue compatibility for organ transplantation.', 4500.00),
(438, 'Skin Prick Allergy Test', 'Identifies allergic reactions to substances.', 2300.00),
(439, 'Helicobacter Pylori (H. Pylori) Test', 'Detects H. pylori bacteria linked to stomach ulcers.', 1400.00),
(440, 'Autoimmune Panel', 'Screens for autoimmune diseases like lupus and rheumatoid arthritis.', 2800.00),
(441, 'Heavy Metal Toxicity Test', 'Measures lead, mercury, and arsenic levels in blood.', 3000.00),
(442, 'Celiac Disease Test', 'Detects gluten intolerance and celiac disease.', 2000.00),
(443, 'Tumor Marker Test (CEA, AFP, CA-125)', 'Checks for cancer markers in blood.', 2500.00),
(444, 'Ferritin Test', 'Measures iron storage levels in the body.', 900.00),
(445, 'Insulin Fasting Test', 'Determines insulin levels for diabetes diagnosis.', 1200.00),
(446, 'Parathyroid Hormone (PTH) Test', 'Assesses parathyroid gland function.', 1800.00),
(447, 'Zinc Level Test', 'Measures zinc levels in blood.', 700.00),
(448, 'Magnesium Test', 'Determines magnesium levels for nerve and muscle health.', 750.00),
(449, 'Homocysteine Test', 'Assesses risk of heart disease and vitamin B deficiency.', 1300.00),
(450, 'Leptin Test', 'Measures leptin levels related to obesity and metabolism.', 2200.00);

select * from labtest


INSERT INTO internshipprogram (programid, programname, duration, description) VALUES
(501, 'Medical Internship', '6 months', 'Hands-on experience in patient care, diagnostics, and hospital procedures.'),
(502, 'Nursing Internship', '6 months', 'Training in patient care, medication administration, and medical procedures.'),
(503, 'Pharmacy Internship', '3 months', 'Understanding pharmaceutical practices, prescriptions, and drug interactions.'),
(504, 'Radiology Internship', '4 months', 'Practical exposure to X-rays, MRIs, CT scans, and other imaging techniques.'),
(505, 'Physiotherapy Internship', '5 months', 'Learning rehabilitation techniques for patients with physical impairments.'),
(506, 'Biomedical Engineering Internship', '6 months', 'Involvement in medical device design, maintenance, and hospital equipment.'),
(507, 'Hospital Administration Internship', '6 months', 'Introduction to healthcare management, policy-making, and operations.'),
(508, 'Clinical Psychology Internship', '4 months', 'Exposure to patient counseling, mental health assessments, and therapy techniques.'),
(509, 'Nutrition and Dietetics Internship', '3 months', 'Practical learning in meal planning, dietary needs, and nutrition counseling.'),
(510, 'Dental Internship', '12 months', 'Hands-on practice in dental procedures, orthodontics, and oral health care.'),
(511, 'Ophthalmology Internship', '6 months', 'Training in eye care, vision testing, and minor ophthalmic procedures.'),
(512, 'Orthopedic Internship', '6 months', 'Exposure to fracture treatments, physiotherapy, and orthopedic surgeries.'),
(513, 'Anesthesia Internship', '4 months', 'Learning about anesthesia administration and perioperative care.'),
(514, 'Pathology Internship', '5 months', 'Understanding lab procedures, diagnostics, and sample analysis.'),
(515, 'Microbiology Internship', '6 months', 'Study of microbes, infections, and antibiotic resistance in a hospital setting.'),
(516, 'Cardiology Internship', '6 months', 'Training in ECG interpretation, echocardiography, and cardiac patient management.'),
(517, 'Pediatrics Internship', '6 months', 'Exposure to child healthcare, vaccinations, and pediatric diseases.'),
(518, 'Gynecology Internship', '6 months', 'Hands-on learning in maternal care, delivery procedures, and gynecological surgeries.'),
(519, 'Dermatology Internship', '5 months', 'Practice in skin disease treatments, cosmetic procedures, and diagnosis.'),
(520, 'Emergency Medicine Internship', '6 months', 'Exposure to trauma care, life-saving interventions, and emergency procedures.'),
(521, 'General Surgery Internship', '12 months', 'Training in surgical techniques, minor and major operations, and post-op care.'),
(522, 'ENT Internship', '6 months', 'Learning treatments related to ear, nose, and throat conditions.'),
(523, 'Urology Internship', '6 months', 'Training in urinary system disorders and minor urological procedures.'),
(524, 'Endocrinology Internship', '5 months', 'Practical exposure to hormone-related diseases and treatments.'),
(525, 'Oncology Internship', '6 months', 'Understanding cancer treatments, chemotherapy, and patient management.'),
(526, 'Neurology Internship', '6 months', 'Hands-on training in nervous system disorders, EEGs, and neuro exams.'),
(527, 'Gastroenterology Internship', '6 months', 'Exposure to digestive system disorders and endoscopic procedures.'),
(528, 'Nephrology Internship', '6 months', 'Understanding kidney diseases, dialysis, and patient care.'),
(529, 'Pulmonology Internship', '5 months', 'Training in respiratory disorders, pulmonary function tests, and treatments.'),
(530, 'Forensic Medicine Internship', '6 months', 'Learning forensic pathology, autopsy procedures, and medical-legal cases.'),
(531, 'Psychiatry Internship', '6 months', 'Hands-on experience in mental health treatments and counseling sessions.'),
(532, 'Geriatrics Internship', '5 months', 'Exposure to elderly patient care, age-related diseases, and palliative care.'),
(533, 'Public Health Internship', '4 months', 'Understanding epidemiology, disease prevention, and health policies.'),
(534, 'Sports Medicine Internship', '6 months', 'Training in sports injuries, physiotherapy, and rehabilitation techniques.'),
(535, 'Occupational Therapy Internship', '5 months', 'Learning about patient rehabilitation for daily activities and work-related injuries.'),
(536, 'Speech Therapy Internship', '5 months', 'Practical experience in speech disorder treatments and voice therapy.'),
(537, 'Genetics Internship', '6 months', 'Training in genetic counseling, DNA testing, and hereditary disease management.'),
(538, 'Homeopathy Internship', '12 months', 'Hands-on experience in homeopathic medicine and natural treatments.'),
(539, 'Ayurveda Internship', '12 months', 'Learning traditional Ayurvedic treatments and holistic healing techniques.'),
(540, 'Unani Medicine Internship', '12 months', 'Exposure to Unani medical philosophy, herbal medicines, and treatment methods.'),
(541, 'Siddha Medicine Internship', '12 months', 'Understanding Siddha system of medicine and its applications.'),
(542, 'Physician Assistant Internship', '6 months', 'Training in assisting doctors, patient care, and clinical procedures.'),
(543, 'Veterinary Internship', '6 months', 'Hands-on experience in animal healthcare and veterinary medicine.'),
(544, 'Health Informatics Internship', '6 months', 'Exposure to digital healthcare systems and medical data management.'),
(545, 'Biostatistics Internship', '6 months', 'Learning statistical methods for medical research and clinical trials.'),
(546, 'Epidemiology Internship', '6 months', 'Understanding disease outbreaks, public health studies, and data analysis.'),
(547, 'Medical Transcription Internship', '3 months', 'Training in converting medical reports and physician notes into text.'),
(548, 'Pharmaceutical Research Internship', '6 months', 'Exposure to drug development, clinical trials, and regulatory approvals.'),
(549, 'Toxicology Internship', '6 months', 'Learning about poisoning cases, forensic toxicology, and antidote research.'),
(550, 'Hospital IT Internship', '6 months', 'Hands-on experience in healthcare software, hospital databases, and IT systems.');

select * from internshipprogram


INSERT INTO doctor (doctorid, firstname, lastname, specialization, departmentid, phonenumber, email) VALUES
(601, 'Amit', 'Sharma', 'Cardiologist', 201, '+91-9810000001', 'amit.sharma@hospital.com'),
(602, 'Neha', 'Gupta', 'Neurologist', 202, '+91-9810000002', 'neha.gupta@hospital.com'),
(603, 'Ravi', 'Patel', 'Orthopedic Surgeon', 203, '+91-9810000003', 'ravi.patel@hospital.com'),
(604, 'Priya', 'Reddy', 'Pediatrician', 204, '+91-9810000004', 'priya.reddy@hospital.com'),
(605, 'Anil', 'Verma', 'General Surgeon', 205, '+91-9810000005', 'anil.verma@hospital.com'),
(606, 'Sunita', 'Joshi', 'Gynecologist', 206, '+91-9810000006', 'sunita.joshi@hospital.com'),
(607, 'Rajesh', 'Kumar', 'Dermatologist', 207, '+91-9810000007', 'rajesh.kumar@hospital.com'),
(608, 'Meera', 'Singh', 'Endocrinologist', 208, '+91-9810000008', 'meera.singh@hospital.com'),
(609, 'Vikram', 'Tiwari', 'ENT Specialist', 209, '+91-9810000009', 'vikram.tiwari@hospital.com'),
(610, 'Pooja', 'Chopra', 'Ophthalmologist', 210, '+91-9810000010', 'pooja.chopra@hospital.com'),
(611, 'Sanjay', 'Mishra', 'Pulmonologist', 211, '+91-9810000011', 'sanjay.mishra@hospital.com'),
(612, 'Kavita', 'Bajaj', 'Urologist', 212, '+91-9810000012', 'kavita.bajaj@hospital.com'),
(613, 'Arun', 'Malhotra', 'Oncologist', 213, '+91-9810000013', 'arun.malhotra@hospital.com'),
(614, 'Swati', 'Deshmukh', 'Nephrologist', 214, '+91-9810000014', 'swati.deshmukh@hospital.com'),
(615, 'Deepak', 'Yadav', 'Hematologist', 215, '+91-9810000015', 'deepak.yadav@hospital.com'),
(616, 'Smita', 'Jain', 'Psychiatrist', 216, '+91-9810000016', 'smita.jain@hospital.com'),
(617, 'Rohit', 'Kapoor', 'Gastroenterologist', 217, '+91-9810000017', 'rohit.kapoor@hospital.com'),
(618, 'Anjali', 'Dutta', 'Radiologist', 218, '+91-9810000018', 'anjali.dutta@hospital.com'),
(619, 'Harsh', 'Saxena', 'Anesthesiologist', 219, '+91-9810000019', 'harsh.saxena@hospital.com'),
(620, 'Nidhi', 'Bose', 'Plastic Surgeon', 220, '+91-9810000020', 'nidhi.bose@hospital.com'),
(621, 'Gaurav', 'Rana', 'Emergency Medicine', 221, '+91-9810000021', 'gaurav.rana@hospital.com'),
(622, 'Shruti', 'Mehta', 'Forensic Pathologist', 222, '+91-9810000022', 'shruti.mehta@hospital.com'),
(623, 'Akhil', 'Pandey', 'Immunologist', 223, '+91-9810000023', 'akhil.pandey@hospital.com'),
(624, 'Pallavi', 'Agarwal', 'Rheumatologist', 224, '+91-9810000024', 'pallavi.agarwal@hospital.com'),
(625, 'Vinay', 'Bansal', 'Geriatrician', 225, '+91-9810000025', 'vinay.bansal@hospital.com'),
(626, 'Tanya', 'Raj', 'Sports Medicine', 226, '+91-9810000026', 'tanya.raj@hospital.com'),
(627, 'Mohit', 'Seth', 'Palliative Care', 227, '+91-9810000027', 'mohit.seth@hospital.com'),
(628, 'Rekha', 'Dubey', 'Pathologist', 228, '+91-9810000028', 'rekha.dubey@hospital.com'),
(629, 'Uday', 'Menon', 'Toxicologist', 229, '+91-9810000029', 'uday.menon@hospital.com'),
(630, 'Ruchi', 'Kohli', 'Infectious Disease Specialist', 230, '+91-9810000030', 'ruchi.kohli@hospital.com'),
(631, 'Suresh', 'Pillai', 'Allergist', 231, '+91-9810000031', 'suresh.pillai@hospital.com'),
(632, 'Komal', 'Khan', 'Venereologist', 232, '+91-9810000032', 'komal.khan@hospital.com'),
(633, 'Tarun', 'Sundar', 'Rehabilitation Medicine', 233, '+91-9810000033', 'tarun.sundar@hospital.com'),
(634, 'Farah', 'Shaikh', 'Geneticist', 234, '+91-9810000034', 'farah.shaikh@hospital.com'),
(635, 'Vishal', 'Bhatt', 'Nuclear Medicine', 235, '+91-9810000035', 'vishal.bhatt@hospital.com'),
(636, 'Sneha', 'Narayan', 'Therapist', 236, '+91-9810000036', 'sneha.narayan@hospital.com'),
(637, 'Chetan', 'Krishna', 'Occupational Therapist', 237, '+91-9810000037', 'chetan.krishna@hospital.com'),
(638, 'Simran', 'Patnaik', 'Speech Therapist', 238, '+91-9810000038', 'simran.patnaik@hospital.com'),
(639, 'Prakash', 'Das', 'Clinical Pharmacologist', 239, '+91-9810000039', 'prakash.das@hospital.com'),
(640, 'Yamini', 'Mahajan', 'Medical Geneticist', 240, '+91-9810000040', 'yamini.mahajan@hospital.com'),
(641, 'Sandeep', 'Ghosh', 'Chest Specialist', 241, '+91-9810000041', 'sandeep.ghosh@hospital.com'),
(642, 'Kirti', 'Soni', 'Sexologist', 242, '+91-9810000042', 'kirti.soni@hospital.com'),
(643, 'Ajay', 'Kulkarni', 'Homeopathic Doctor', 243, '+91-9810000043', 'ajay.kulkarni@hospital.com'),
(644, 'Mona', 'Shah', 'Ayurvedic Doctor', 244, '+91-9810000044', 'mona.shah@hospital.com'),
(645, 'Dinesh', 'Rao', 'Unani Medicine', 245, '+91-9810000045', 'dinesh.rao@hospital.com'),
(646, 'Zoya', 'Iqbal', 'Siddha Medicine', 246, '+91-9810000046', 'zoya.iqbal@hospital.com'),
(647, 'Parth', 'Nair', 'Clinical Researcher', 247, '+91-9810000047', 'parth.nair@hospital.com'),
(648, 'Nikita', 'Vyas', 'Healthcare IT Specialist', 248, '+91-9810000048', 'nikita.vyas@hospital.com'),
(649, 'Karan', 'Rajput', 'Epidemiologist', 249, '+91-9810000049', 'karan.rajput@hospital.com'),
(650, 'Sonia', 'Goel', 'Biostatistician', 250, '+91-9810000050', 'sonia.goel@hospital.com');

select * from doctor


INSERT INTO patient (patientid, firstname, lastname, dateofbirth, gender, phonenumber, address, insuranceid, emergencycontactid) VALUES
(701, 'Aryan', 'Sharma', '1991-03-15', 'm', '+91-9811110701', '123 Connaught Place, Delhi', 1, 101),
(702, 'Neha', 'Verma', '1988-07-21', 'f', '+91-9811110702', '45 Civil Lines, Mumbai', 2, 102),
(703, 'Kabir', 'Mishra', '1995-11-10', 'm', '+91-9811110703', '67 Lajpat Nagar, Bangalore', 33, 103),
(704, 'Priya', 'Joshi', '2000-02-05', 'f', '+91-9811110704', '78 Banjara Hills, Hyderabad', 4, 104),
(705, 'Rohan', 'Singh', '1992-09-25', 'm', '+91-9811110705', '89 Sector 5, Noida', 5, 105),
(706, 'Sanya', 'Kapoor', '1986-06-17', 'f', '+91-9811110706', '34 MG Road, Pune', 6, 106),
(707, 'Ishaan', 'Nair', '1997-01-14', 'm', '+91-9811110707', '90 Brigade Road, Chennai', 7, 107),
(708, 'Anjali', 'Tiwari', '1984-10-12', 'f', '+91-9811110708', '21 Marine Drive, Kolkata', 8, 108),
(709, 'Yash', 'Chopra', '1991-12-05', 'm', '+91-9811110709', '88 Ring Road, Ahmedabad', 9, 109),
(710, 'Tanisha', 'Malhotra', '1998-03-29', 'f', '+91-9811110710', '54 Whitefield, Bangalore', 10, 110),
(711, 'Aditya', 'Bajaj', '1989-07-21', 'm', '+91-9811110711', '23 Gariahat, Kolkata', 11, 111),
(712, 'Meera', 'Rana', '1993-10-14', 'f', '+91-9811110712', '67 Model Town, Delhi', 12, 112),
(713, 'Nitin', 'Mehta', '2001-01-07', 'm', '+91-9811110713', '78 Andheri East, Mumbai', 13, 113),
(714, 'Divya', 'Deshmukh', '1996-08-30', 'f', '+91-9811110714', '90 Kothrud, Pune', 14, 114),
(715, 'Kunal', 'Yadav', '1984-05-25', 'm', '+91-9811110715', '56 MG Road, Lucknow', 15, 115),
(716, 'Riya', 'Jain', '1998-09-12', 'f', '+91-9811110716', '77 Kalyan Nagar, Hyderabad', 16, 116),
(717, 'Siddharth', 'Kapoor', '1994-11-18', 'm', '+91-9811110717', '22 Connaught Place, Delhi', 17, 117),
(718, 'Vidhi', 'Dutta', '1986-04-05', 'f', '+91-9811110718', '43 Malad West, Mumbai', 18, 118),
(719, 'Harsh', 'Saxena', '1990-02-28', 'm', '+91-9811110719', '11 JP Nagar, Bangalore', 19, 119),
(720, 'Bhavna', 'Bose', '2000-06-21', 'f', '+91-9811110720', '78 Alwarpet, Chennai', 20, 120),
(721, 'Rajat', 'Rana', '1985-12-10', 'm', '+91-9811110721', '34 Gomti Nagar, Lucknow', 21, 121),
(722, 'Neelam', 'Mehta', '1992-07-19', 'f', '+91-9811110722', '21 Salt Lake, Kolkata', 22, 122),
(723, 'Arjun', 'Pandey', '1999-09-23', 'm', '+91-9811110723', '67 Indiranagar, Bangalore', 23, 123),
(724, 'Diya', 'Agarwal', '1995-03-08', 'f', '+91-9811110724', '12 Hazratganj, Lucknow', 24, 124),
(725, 'Mohit', 'Bansal', '1997-10-14', 'm', '+91-9811110725', '78 Madhapur, Hyderabad', 25, 125),
(726, 'Esha', 'Raj', '1991-05-01', 'f', '+91-9811110726', '34 Hinjewadi, Pune', 26, 126),
(727, 'Suresh', 'Seth', '1989-08-25', 'm', '+91-9811110727', '90 Green Park, Delhi', 27, 127),
(728, 'Nandini', 'Dubey', '2002-12-15', 'f', '+91-9811110728', '23 Sarjapur, Bangalore', 28, 128),
(729, 'Ujjwal', 'Menon', '1994-04-20', 'm', '+91-9811110729', '56 Anna Nagar, Chennai', 29, 129),
(730, 'Radhika', 'Kohli', '1983-11-30', 'f', '+91-9811110730', '12 JP Nagar, Bangalore', 30, 130),
(731, 'Chetan', 'Pillai', '1996-06-07', 'm', '+91-9811110731', '34 Banjara Hills, Hyderabad', 31, 131),
(732, 'Asmita', 'Khan', '1998-09-11', 'f', '+91-9811110732', '21 T Nagar, Chennai', 32, 132),
(733, 'Dinesh', 'Sundar', '1993-02-22', 'm', '+91-9811110733', '67 Kukatpally, Hyderabad', 33, 133),
(734, 'Fatima', 'Shaikh', '2000-11-14', 'f', '+91-9811110734', '90 Wakad, Pune', 34, 134),
(735, 'Krishna', 'Bhatt', '1992-05-28', 'm', '+91-9811110735', '12 Powai, Mumbai', 35, 135),
(736, 'Mona', 'Narayan', '1984-07-10', 'f', '+91-9811110736', '34 Jayanagar, Bangalore', 36, 136),
(737, 'Ramesh', 'Krishna', '1997-04-21', 'm', '+91-9811110737', '78 Malviya Nagar, Delhi', 37, 137),
(738, 'Shalini', 'Patnaik', '1999-09-05', 'f', '+91-9811110738', '56 Patia, Bhubaneswar', 38, 138),
(739, 'Mahesh', 'Das', '1991-06-30', 'm', '+91-9811110739', '21 Rajarhat, Kolkata', 39, 139),
(740, 'Aishwarya', 'Raj', '1988-02-18', 'f', '+91-9811110740', '90 Sector 44, Chandigarh', 40, 140),
(741, 'Aish', 'Thummala', '1988-02-18', 'f', '+91-9811110741', '90 Sector 44, Chandigarh', 41, 141),
(742, 'Arun', 'Maharajan', '1988-02-18', 'm', '+91-9811110742', '90 Sector 44, Chandigarh', 42, 142),
(743, 'Arjun', 'Kattur', '1988-02-18', 'm', '+91-9811110743', '90 Sector 44, Chandigarh', 43, 143),
(744, 'Amit', 'Singh', '1988-02-18', 'm', '+91-9811110744', '90 Sector 44, Chandigarh', 44, 144),
(745, 'Karunya', 'Kitty', '1988-02-18', 'f', '+91-9811110745', '90 Sector 44, Chandigarh', 45, 145),
(746, 'Sumit', 'Singh', '1988-02-18', 'm', '+91-9811110746', '90 Sector 44, Chandigarh', 46, 146),
(747, 'Sameer', 'Mahajan', '1988-02-18', 'm', '+91-9811110747', '90 Sector 44, Chandigarh', 47,147),
(748, 'Sumitha', 'Polineni', '1988-02-18', 'f', '+91-9811110748', '90 Sector 44, Chandigarh', 48, 148),
(749, 'Ramani', 'Kitchulu', '1988-02-18', 'f', '+91-9811110749', '90 Sector 44, Chandigarh', 49, 149),
(750, 'Lokesh', 'Chowdary', '1988-02-18', 'm', '+91-9811110750', '90 Sector 44, Chandigarh', 50, 150);

select * from patient

INSERT INTO equipment (equipmentid, equipmentname, supplierid, purchasedate, warrantyperiod, status) VALUES
(1801, 'X-Ray Machine1', 301, '2022-05-15', 1024, 'operational'),
(1802, 'MRI Scanner1', 302, '2021-08-10', 1036, 'under maintenance'),
(1803, 'CT Scanner1', 303, '2023-01-05', 1048, 'operational'),
(1804, 'Ultrasound Machine1', 304, '2020-11-20', 1060, 'out of service'),
(1805, 'ECG Machine1', 305, '2022-03-30', 1036, 'operational'),
(1806, 'Ventilator1', 306, '2019-07-25', 1060, 'out of service'),
(1807, 'Dialysis Machine1', 307, '2023-06-15', 1024, 'operational'),
(1808, 'Defibrillator1',308, '2021-09-18', 1048, 'under maintenance'),
(1809, 'Endoscope1', 309, '2022-02-11', 1036, 'operational'),
(1810, 'Surgical Robot1', 310, '2023-12-05', 1024, 'operational'),
(1811, 'X-Ray Machine2', 311, '2022-05-15', 1024, 'operational'),
(1812, 'MRI Scanner2', 312, '2021-08-10', 1036, 'under maintenance'),
(1813, 'CT Scanner2', 313, '2023-01-05', 1048, 'operational'),
(1814, 'Ultrasound Machine2', 314, '2020-11-20', 1060, 'out of service'),
(1815, 'ECG Machine2', 315, '2022-03-30', 1036, 'operational'),
(1816, 'Ventilator2', 316, '2019-07-25', 1060, 'out of service'),
(1817, 'Dialysis Machine2', 317, '2023-06-15', 1024, 'operational'),
(1818, 'Defibrillator2',318, '2021-09-18', 1048, 'under maintenance'),
(1819, 'Endoscope2', 319, '2022-02-11', 1036, 'operational'),
(1820, 'X-Ray Machine3', 320, '2022-05-15', 1024, 'operational'),
(1821, 'MRI Scanner3', 321, '2021-08-10', 1036, 'under maintenance'),
(1822, 'CT Scanner3', 322, '2023-01-05', 1048, 'operational'),
(1823, 'Ultrasound Machine3', 323, '2020-11-20', 1060, 'out of service'),
(1824, 'ECG Machine3', 324, '2022-03-30', 1036, 'operational'),
(1825, 'Ventilator3', 325, '2019-07-25', 1060, 'out of service'),
(1826, 'Dialysis Machine3', 326, '2023-06-15', 1024, 'operational'),
(1827, 'Defibrillator3',327, '2021-09-18', 1048, 'under maintenance'),
(1828, 'Endoscope3', 328, '2022-02-11', 1036, 'operational'),
(1829, 'X-Ray Machine4', 329, '2022-05-15', 1024, 'operational'),
(1830, 'MRI Scanner4', 330, '2021-08-10', 1036, 'under maintenance'),
(1831, 'CT Scanner4', 331, '2023-01-05', 1048, 'operational'),
(1832, 'Ultrasound Machine4', 332, '2020-11-20', 1060, 'out of service'),
(1833, 'ECG Machine4', 333, '2022-03-30', 1036, 'operational'),
(1834, 'Ventilator4', 334, '2019-07-25', 1060, 'out of service'),
(1835, 'Dialysis Machine4', 335, '2023-06-15', 1024, 'operational'),
(1836, 'Defibrillator4',336, '2021-09-18', 1048, 'under maintenance'),
(1837, 'Endoscope4', 337, '2022-02-11', 1036, 'operational'),
(1838, 'X-Ray Machine5', 338, '2022-05-15', 1024, 'operational'),
(1839, 'MRI Scanner5', 339, '2021-08-10', 1036, 'under maintenance'),
(1840, 'CT Scanner5', 340, '2023-01-05', 1048, 'operational'),
(1841, 'Ultrasound Machine5', 341, '2020-11-20', 1060, 'out of service'),
(1842, 'ECG Machine5', 342, '2022-03-30', 1036, 'operational'),
(1843, 'Ventilator5', 343, '2019-07-25', 1060, 'out of service'),
(1844, 'Dialysis Machine5', 344, '2023-06-15', 1024, 'operational'),
(1845, 'Defibrillator5',345, '2021-09-18', 1048, 'under maintenance'),
(1846, 'Endoscope5', 346, '2022-02-11', 1036, 'operational'),
(1847, 'Surgical Robot2', 347, '2023-12-05', 1024, 'operational'),
(1848, 'Surgical Robot3', 348, '2023-12-05', 1024, 'operational'),
(1849, 'Surgical Robot4', 349, '2023-12-05', 1024, 'operational'),
(1850, 'Surgical Robot5', 350, '2023-12-05', 1024, 'operational');

select * from equipment


INSERT INTO staff (staffid, firstname, lastname, role, departmentid, phonenumber, email) VALUES
(2001, 'Alice', 'Johnson', 'Doctor', 201, '1234567890', 'alice.johnson@hospital.com'),
(2002, 'Bob', 'Smith', 'Nurse', 202, '1234567891', 'bob.smith@hospital.com'),
(2003, 'Charlie', 'Brown', 'Surgeon', 203, '1234567892', 'charlie.brown@hospital.com'),
(2004, 'Diana', 'Evans', 'Radiologist', 206, '1234567893', 'diana.evans@hospital.com'),
(2005, 'Ethan', 'Davis', 'Pediatrician', 204, '1234567894', 'ethan.davis@hospital.com'),
(2006, 'Fiona', 'White', 'Psychiatrist', 217, '1234567895', 'fiona.white@hospital.com'),
(2007, 'George', 'Harris', 'Orthopedic Surgeon', 203, '1234567896', 'george.harris@hospital.com'),
(2008, 'Hannah', 'Miller', 'Cardiologist', 201, '1234567897', 'hannah.miller@hospital.com'),
(2009, 'Ian', 'Moore', 'Neurosurgeon', 202, '1234567898', 'ian.moore@hospital.com'),
(2010, 'Jack', 'Taylor', 'Anesthesiologist', 220, '1234567899', 'jack.taylor@hospital.com'),
(2011, 'Karen', 'Anderson', 'ER Doctor', 225, '1234567800', 'karen.anderson@hospital.com'),
(2012, 'Leo', 'Wilson', 'Gynecologist', 221, '1234567801', 'leo.wilson@hospital.com'),
(2013, 'Mia', 'Martinez', 'Ophthalmologist', 214, '1234567802', 'mia.martinez@hospital.com'),
(2014, 'Nathan', 'Garcia', 'Pathologist', 233, '1234567803', 'nathan.garcia@hospital.com'),
(2015, 'Olivia', 'Rodriguez', 'Oncologist', 205, '1234567804', 'olivia.rodriguez@hospital.com'),
(2016, 'Paul', 'Lopez', 'Plastic Surgeon', 219, '1234567805', 'paul.lopez@hospital.com'),
(2017, 'Quinn', 'Hill', 'Urologist', 213, '1234567806', 'quinn.hill@hospital.com'),
(2018, 'Rachel', 'Scott', 'Hematologist', 212, '1234567807', 'rachel.scott@hospital.com'),
(2019, 'Samuel', 'Green', 'Emergency Physician', 225, '1234567808', 'samuel.green@hospital.com'),
(2020, 'Tina', 'Baker', 'Dermatologist', 207, '1234567809', 'tina.baker@hospital.com'),
(2021, 'Uma', 'Gonzalez', 'Neurologist', 202, '1234567810', 'uma.gonzalez@hospital.com'),
(2022, 'Victor', 'Perez', 'Rheumatologist', 216, '1234567811', 'victor.perez@hospital.com'),
(2023, 'Wendy', 'Carter', 'Gastroenterologist', 208, '1234567812', 'wendy.carter@hospital.com'),
(2024, 'Xander', 'Foster', 'Nephrologist', 210, '1234567813', 'xander.foster@hospital.com'),
(2025, 'Yvonne', 'Rivera', 'Immunologist', 228, '1234567814', 'yvonne.rivera@hospital.com'),
(2026, 'Zach', 'Bryant', 'Pulmonologist', 209, '1234567815', 'zach.bryant@hospital.com'),
(2027, 'Adam', 'Cooper', 'Allergist', 231, '1234567816', 'adam.cooper@hospital.com'),
(2028, 'Bella', 'Murphy', 'Anesthesiologist', 220, '1234567817', 'bella.murphy@hospital.com'),
(2029, 'Chris', 'Bailey', 'Endocrinologist', 211, '1234567818', 'chris.bailey@hospital.com'),
(2030, 'Derek', 'King', 'Palliative Care Specialist', 230, '1234567819', 'derek.king@hospital.com'),
(2031, 'Eva', 'Young', 'Toxicologist', 229, '1234567820', 'eva.young@hospital.com'),
(2032, 'Frank', 'Ward', 'Occupational Therapist', 243, '1234567821', 'frank.ward@hospital.com'),
(2033, 'Grace', 'Barnes', 'Physical Therapist', 223, '1234567822', 'grace.barnes@hospital.com'),
(2034, 'Harry', 'Allen', 'Transplant Surgeon', 239, '1234567823', 'harry.allen@hospital.com'),
(2035, 'Ivy', 'Torres', 'Vascular Surgeon', 240, '1234567824', 'ivy.torres@hospital.com'),
(2036, 'Jake', 'Nguyen', 'Pain Management Specialist', 238, '1234567825', 'jake.nguyen@hospital.com'),
(2037, 'Kelly', 'Ross', 'Geriatrician', 227, '1234567826', 'kelly.ross@hospital.com'),
(2038, 'Liam', 'Reed', 'Homeopathic Doctor', 248, '1234567827', 'liam.reed@hospital.com'),
(2039, 'Megan', 'Howard', 'Ayurvedic Doctor', 249, '1234567828', 'megan.howard@hospital.com'),
(2040, 'Noah', 'Hughes', 'Sports Medicine Doctor', 224, '1234567829', 'noah.hughes@hospital.com'),
(2041, 'Olga', 'Nelson', 'Sleep Medicine Specialist', 236, '1234567830', 'olga.nelson@hospital.com'),
(2042, 'Patrick', 'Bennett', 'Nuclear Medicine Specialist', 234, '1234567831', 'patrick.bennett@hospital.com'),
(2043, 'Quincy', 'Wood', 'Forensic Medicine Specialist', 235, '1234567832', 'quincy.wood@hospital.com'),
(2044, 'Rebecca', 'Mitchell', 'Medical Geneticist', 232, '1234567833', 'rebecca.mitchell@hospital.com'),
(2045, 'Scott', 'Flores', 'Community Medicine Doctor', 245, '1234567834', 'scott.flores@hospital.com'),
(2046, 'Tiffany', 'Morgan', 'Public Health Officer', 246, '1234567835', 'tiffany.morgan@hospital.com'),
(2047, 'Ursula', 'Bell', 'Biotechnology Researcher', 247, '1234567836', 'ursula.bell@hospital.com'),
(2048, 'Vincent', 'Griffin', 'Aerospace Medicine Specialist', 244, '1234567837', 'vincent.griffin@hospital.com'),
(2049, 'Willow', 'Simmons', 'General Surgeon', 218, '1234567838', 'willow.simmons@hospital.com'),
(2050, 'Xavier', 'Coleman', 'Emergency Medicine Doctor', 225, '1234567839', 'xavier.coleman@hospital.com');
 
 select * from staff

 INSERT INTO appointment (appointmentid, patientid, doctorid, appointmentdate, appointmenttime, status) VALUES
(3001, 701, 601, '2025-03-10', '09:00:00', 'scheduled'),
(3002, 702, 602, '2025-03-11', '10:30:00', 'scheduled'),
(3003, 703, 603, '2025-03-12', '11:00:00', 'scheduled'),
(3004, 704, 604, '2025-03-13', '14:00:00', 'scheduled'),
(3005, 705, 605, '2025-03-14', '15:30:00', 'scheduled'),
(3006, 706, 606, '2025-03-15', '08:45:00', 'scheduled'),
(3007, 707, 607, '2025-03-16', '10:15:00', 'scheduled'),
(3008, 708, 608, '2025-03-17', '13:30:00', 'scheduled'),
(3009, 709, 609, '2025-03-18', '16:00:00', 'scheduled'),
(3010, 710, 610, '2025-03-19', '09:15:00', 'scheduled'),
(3011, 711, 611, '2025-03-20', '11:45:00', 'scheduled'),
(3012, 712, 612, '2025-03-21', '14:15:00', 'scheduled'),
(3013, 713, 613, '2025-03-22', '08:30:00', 'scheduled'),
(3014, 714, 614, '2025-03-23', '10:45:00', 'scheduled'),
(3015, 715, 615, '2025-03-24', '13:00:00', 'scheduled'),
(3016, 716, 616, '2025-03-25', '15:15:00', 'scheduled'),
(3017, 717, 617, '2025-03-26', '09:30:00', 'scheduled'),
(3018, 718, 618, '2025-03-27', '11:00:00', 'scheduled'),
(3019, 719, 619, '2025-03-28', '14:45:00', 'scheduled'),
(3020, 720, 620, '2025-03-29', '16:30:00', 'scheduled'),
(3021, 721, 621, '2025-03-30', '08:15:00', 'completed'),
(3022, 722, 622, '2025-03-31', '10:45:00', 'completed'),
(3023, 723, 623, '2025-04-01', '13:15:00', 'completed'),
(3024, 724, 624, '2025-04-02', '15:00:00', 'completed'),
(3025, 725, 625, '2025-04-03', '09:45:00', 'completed'),
(3026, 726, 626, '2025-04-04', '11:30:00', 'completed'),
(3027, 727, 627, '2025-04-05', '14:00:00', 'completed'),
(3028, 728, 628, '2025-04-06', '16:15:00', 'completed'),
(3029, 729, 629, '2025-04-07', '08:45:00', 'completed'),
(3030, 730, 630, '2025-04-08', '10:30:00', 'completed'),
(3031, 731, 631, '2025-04-09', '13:45:00', 'canceled'),
(3032, 732, 632, '2025-04-10', '15:30:00', 'canceled'),
(3033, 733, 633, '2025-04-11', '09:15:00', 'canceled'),
(3034, 734, 634, '2025-04-12', '11:00:00', 'canceled'),
(3035, 735, 635, '2025-04-13', '14:30:00', 'canceled'),
(3036, 736, 636, '2025-04-14', '16:45:00', 'canceled'),
(3037, 737, 637, '2025-04-15', '08:30:00', 'canceled'),
(3038, 738, 638, '2025-04-16', '10:15:00', 'canceled'),
(3039, 739, 639, '2025-04-17', '13:00:00', 'canceled'),
(3040, 740, 640, '2025-04-18', '15:15:00', 'canceled'),
(3041, 741, 641, '2025-04-19', '09:30:00', 'scheduled'),
(3042, 742, 642, '2025-04-20', '11:45:00', 'scheduled'),
(3043, 743, 643, '2025-04-21', '14:15:00', 'scheduled'),
(3044, 744, 644, '2025-04-22', '08:30:00', 'scheduled'),
(3045, 745, 645, '2025-04-23', '10:45:00', 'scheduled'),
(3046, 746, 646, '2025-04-24', '13:00:00', 'scheduled'),
(3047, 747, 647, '2025-04-25', '15:15:00', 'scheduled'),
(3048, 748, 648, '2025-04-26', '09:30:00', 'scheduled'),
(3049, 749, 649, '2025-04-27', '11:00:00', 'scheduled'),
(3050, 750, 650, '2025-04-28', '14:45:00', 'scheduled');

select * from appointment


INSERT INTO prescription (prescriptionid, patientid, doctorid, medicationname, dosageinstructions, prescriptiondate) VALUES
(4001, 701, 601, 'Amoxicillin', 'Take one tablet twice a day for 7 days', '2025-02-10'),
(4002, 702, 602, 'Ibuprofen', 'Take one tablet every 6 hours as needed for pain', '2025-02-11'),
(4003, 703, 603, 'Metformin', 'Take one tablet daily with breakfast', '2025-02-12'),
(4004, 704, 604, 'Lisinopril', 'Take one tablet daily with water', '2025-02-13'),
(4005, 705, 605, 'Omeprazole', 'Take one capsule 30 minutes before breakfast', '2025-02-14'),
(4006, 706, 606, 'Atorvastatin', 'Take one tablet at bedtime', '2025-02-15'),
(4007, 707, 607, 'Paracetamol', 'Take one tablet every 4-6 hours as needed for fever', '2025-02-16'),
(4008, 708, 608, 'Prednisone', 'Take one tablet daily for 5 days', '2025-02-17'),
(4009, 709, 609, 'Aspirin', 'Take one tablet daily with food', '2025-02-18'),
(4010, 710, 610, 'Ciprofloxacin', 'Take one tablet twice a day for 10 days', '2025-02-19'),
(4011, 711, 611, 'Albuterol', 'Use inhaler every 4-6 hours as needed', '2025-02-20'),
(4012, 712, 612, 'Simvastatin', 'Take one tablet daily in the evening', '2025-02-21'),
(4013, 713, 613, 'Warfarin', 'Take one tablet once daily', '2025-02-22'),
(4014, 714, 614, 'Losartan', 'Take one tablet daily with or without food', '2025-02-23'),
(4015, 715, 615, 'Furosemide', 'Take one tablet in the morning', '2025-02-24'),
(4016, 716, 616, 'Gabapentin', 'Take one capsule three times daily', '2025-02-25'),
(4017, 717, 617, 'Montelukast', 'Take one tablet daily in the evening', '2025-02-26'),
(4018, 718, 618, 'Hydrochlorothiazide', 'Take one tablet every morning', '2025-02-27'),
(4019, 719, 619, 'Levothyroxine', 'Take one tablet in the morning on an empty stomach', '2025-02-28'),
(4020, 720, 620, 'Tramadol', 'Take one tablet every 6 hours as needed for pain', '2025-03-01'), 
(4021, 721, 621, 'Metoprolol', 'Take one tablet daily with meals', '2025-03-02'),
(4022, 722, 622, 'Clonazepam', 'Take one tablet at bedtime', '2025-03-03'),
(4023, 723, 623, 'Doxycycline', 'Take one capsule daily for 7 days', '2025-03-04'),
(4024, 724, 624, 'Sertraline', 'Take one tablet every morning', '2025-03-04'),
(4025, 725, 625, 'Escitalopram', 'Take one tablet in the evening', '2025-03-04'),
(4026, 726, 626, 'Ranitidine', 'Take one tablet before meals', '2025-03-04'),
(4027, 727, 627, 'Citalopram', 'Take one tablet in the morning', '2025-03-04'),
(4028, 728, 628, 'Azithromycin', 'Take one tablet daily for 3 days', '2025-03-04'),
(4029, 729, 629, 'Trazodone', 'Take one tablet at bedtime', '2025-03-04'),
(4030, 730, 630, 'Bupropion', 'Take one tablet every morning', '2025-03-04'),
(4031, 731, 631, 'Fluoxetine', 'Take one tablet in the morning', '2025-03-04'),
(4032, 732, 632, 'Glipizide', 'Take one tablet 30 minutes before breakfast', '2025-03-04'),
(4033, 733, 633, 'Meloxicam', 'Take one tablet daily with food', '2025-03-04'),
(4034, 734, 634, 'Hydrocodone', 'Take one tablet every 6 hours as needed for pain', '2025-03-04'),
(4035, 735, 635, 'Duloxetine', 'Take one capsule daily', '2025-03-04'),
(4036, 736, 636, 'Venlafaxine', 'Take one tablet in the morning', '2025-03-04'),
(4037, 737, 637, 'Spironolactone', 'Take one tablet in the morning', '2025-03-04'),
(4038, 738, 638, 'Oxycodone', 'Take one tablet every 4-6 hours as needed for pain', '2025-03-04'),
(4039, 739, 639, 'Tamsulosin', 'Take one capsule 30 minutes after the same meal each day', '2025-03-04'),
(4040, 740, 640, 'Lorazepam', 'Take one tablet at bedtime', '2025-03-04');

select * from prescription

INSERT INTO labresult (labresultid, patientid, doctorid, labtestid, resultdate, resultdetails) VALUES
(5001, 701, 601, 401, '2025-02-10', 'Blood sugar level normal'),
(5002, 702, 602, 402, '2025-02-11', 'Cholesterol level slightly elevated'),
(5003, 703, 603, 403, '2025-02-12', 'Complete blood count normal'),
(5004, 704, 604, 404, '2025-02-13', 'Liver function test normal'),
(5005, 705, 605, 405, '2025-02-14', 'Kidney function slightly impaired'),
(5006, 706, 606, 406, '2025-02-15', 'Urinalysis shows no infection'),
(5007, 707, 607, 407, '2025-02-16', 'Electrolyte levels within normal range'),
(5008, 708, 608, 408, '2025-02-17', 'Thyroid function slightly abnormal'),
(5009, 709, 609, 409, '2025-02-18', 'Vitamin D level low'),
(5010, 710, 610, 410, '2025-02-19', 'Iron level slightly low'),
(5011, 711, 611, 411, '2025-02-20', 'Blood pressure within normal range'),
(5012, 712, 612, 412, '2025-02-21', 'No signs of infection in blood sample'),
(5013, 713, 613, 413, '2025-02-22', 'Test for bacterial infection negative'),
(5014, 714, 614, 414, '2025-02-23', 'No signs of anemia'),
(5015, 715, 615, 415, '2025-02-24', 'Glucose levels stable'),
(5016, 716, 616, 416, '2025-02-25', 'Inflammation markers slightly high'),
(5017, 717, 617, 417, '2025-02-26', 'Electrocardiogram (ECG) normal'),
(5018, 718, 618, 418, '2025-02-27', 'No signs of infection in urine'),
(5019, 719, 619, 419, '2025-02-28', 'Hepatitis test negative'),
(5020, 720, 620, 420, '2025-02-28', 'Calcium levels within normal range'),
(5021, 721, 621, 421, '2025-02-01', 'Liver enzymes slightly high'),
(5022, 722, 622, 422, '2025-02-02', 'No abnormalities in ECG'),
(5023, 723, 623, 423, '2025-02-03', 'No presence of kidney stones'),
(5024, 724, 624, 424, '2025-02-04', 'Urine culture negative'),
(5025, 725, 625, 425, '2025-02-05', 'Blood clotting time normal'),
(5026, 726, 626, 426, '2025-02-06', 'No signs of autoimmune disease'),
(5027, 727, 627, 427, '2025-02-07', 'Lipid profile within healthy range'),
(5028, 728, 628, 428, '2025-02-08', 'No signs of osteoporosis'),
(5029, 729, 629, 429, '2025-02-09', 'No abnormalities detected in lung function test'),
(5030, 730, 630, 430, '2025-02-10', 'Blood oxygen level normal'),
(5031, 731, 631, 431, '2025-02-11', 'No signs of bacterial infection'),
(5032, 732, 632, 432, '2025-02-12', 'Kidney function normal'),
(5033, 733, 633, 433, '2025-02-13', 'Thyroid function normal'),
(5034, 734, 634, 434, '2025-02-14', 'White blood cell count within range'),
(5035, 735, 635, 435, '2025-02-15', 'Inflammation markers low'),
(5036, 736, 636, 436, '2025-02-16', 'Liver function slightly abnormal'),
(5037, 737, 637, 437, '2025-02-17', 'Heart rate normal'),
(5038, 738, 638, 438, '2025-02-18', 'No signs of viral infection'),
(5039, 739, 639, 439, '2025-02-19', 'No presence of parasites'),
(5040, 740, 640, 440, '2025-02-20', 'Electrolyte balance normal'),
(5041, 741, 641, 441, '2025-02-21', 'Blood clotting factors within normal range'),
(5042, 742, 642, 442, '2025-02-22', 'No abnormalities in red blood cell count'),
(5043, 743, 643, 443, '2025-02-23', 'Vitamin B12 level sufficient'),
(5044, 744, 644, 444, '2025-02-24', 'No signs of dehydration'),
(5045, 745, 645, 445, '2025-02-25', 'Liver function test within normal range'),
(5046, 746, 646, 446, '2025-02-26', 'Cholesterol levels healthy'),
(5047, 747, 647, 447, '2025-02-27', 'No signs of urinary tract infection'),
(5048, 748, 648, 448, '2025-02-28', 'Electrolyte levels slightly off'),
(5049, 749, 649, 449, '2025-02-01', 'Blood pressure slightly elevated'),
(5050, 750, 650, 450, '2025-02-02', 'No evidence of heart disease');

select * from labresult

INSERT INTO surgery (surgeryid, patientid, doctorid, surgerydate, surgerytype, surgerydetails) VALUES
(7001, 701, 601, '2025-03-05', 'Appendectomy', 'Removal of appendix due to infection'),
(7002, 702, 602, '2025-03-06', 'Cholecystectomy', 'Removal of gallbladder due to gallstones'),
(7003, 703, 603, '2025-03-07', 'Hernia Repair', 'Correction of inguinal hernia'),
(7004, 704, 604, '2025-03-08', 'Cataract Surgery', 'Lens replacement for cataract removal'),
(7005, 705, 605, '2025-03-09', 'Tonsillectomy', 'Removal of tonsils due to chronic infections'),
(7006, 706, 606, '2025-03-10', 'Knee Replacement', 'Replacement of knee joint due to arthritis'),
(7007, 707, 607, '2025-03-11', 'Hip Replacement', 'Replacement of hip joint due to degeneration'),
(7008, 708, 608, '2025-03-12', 'Coronary Bypass', 'Surgery to bypass blocked coronary arteries'),
(7009, 709, 609, '2025-03-13', 'Spinal Fusion', 'Fusion of vertebrae to correct spine issues'),
(7010, 710, 610, '2025-03-14', 'Hysterectomy', 'Removal of uterus due to medical conditions'),
(7011, 711, 611, '2025-03-15', 'Prostatectomy', 'Removal of prostate gland due to cancer'),
(7012, 712, 612, '2025-03-16', 'Gallbladder Surgery', 'Surgical removal of gallbladder'),
(7013, 713, 613, '2025-03-17', 'Mastectomy', 'Removal of breast tissue due to cancer'),
(7014, 714, 614, '2025-03-18', 'Thyroidectomy', 'Removal of thyroid gland due to disease'),
(7015, 715, 615, '2025-03-19', 'Gastric Bypass', 'Weight loss surgery for obesity treatment'),
(7016, 716, 616, '2025-03-20', 'Colectomy', 'Removal of part of the colon due to disease'),
(7017, 717, 617, '2025-03-21', 'Pacemaker Implantation', 'Placement of pacemaker for heart rhythm issues'),
(7018, 718, 618, '2025-03-22', 'Vasectomy', 'Permanent male sterilization procedure'),
(7019, 719, 619, '2025-03-23', 'Cyst Removal', 'Surgical removal of a cyst from the body'),
(7020, 720, 620, '2025-03-24', 'Skin Graft', 'Skin transplant for burn or wound healing'),
(7021, 721, 621, '2025-03-25', 'Carpal Tunnel Surgery', 'Surgery to relieve carpal tunnel syndrome'),
(7022, 722, 622, '2025-03-26', 'Sinus Surgery', 'Procedure to clear blocked sinuses'),
(7023, 723, 623, '2025-03-27', 'Liver Transplant', 'Replacement of diseased liver with healthy donor liver'),
(7024, 724, 624, '2025-03-28', 'Kidney Transplant', 'Replacement of diseased kidney with donor kidney'),
(7025, 725, 625, '2025-03-29', 'Laparoscopy', 'Minimally invasive surgery for abdominal issues'),
(7026, 726, 626, '2025-03-30', 'Retinal Surgery', 'Repair of detached retina in the eye'),
(7027, 727, 627, '2025-03-31', 'Hand Surgery', 'Reconstructive surgery for hand injuries'),
(7028, 728, 628, '2025-04-01', 'Heart Valve Replacement', 'Surgery to replace a damaged heart valve'),
(7029, 729, 629, '2025-04-02', 'Brain Tumor Surgery', 'Removal of brain tumor to relieve pressure'),
(7030, 730, 630, '2025-04-03', 'Orthopedic Surgery', 'Surgery to correct bone and joint problems'),
(7031, 731, 631, '2025-04-04', 'Cesarean Section', 'Surgical delivery of a baby'),
(7032, 732, 632, '2025-04-05', 'Neurosurgery', 'Surgical treatment of nervous system conditions'),
(7033, 733, 633, '2025-04-06', 'Bladder Surgery', 'Surgical repair of bladder issues'),
(7034, 734, 634, '2025-04-07', 'Lung Surgery', 'Surgical removal of lung tumor or infection'),
(7035, 735, 635, '2025-04-08', 'Ear Surgery', 'Procedure to correct hearing issues'),
(7036, 736, 636, '2025-04-09', 'Appendix Drainage', 'Drainage of abscess near appendix'),
(7037, 737, 637, '2025-04-10', 'Skin Tumor Removal', 'Surgical removal of skin tumors or lesions'),
(7038, 738, 638, '2025-04-11', 'Colonoscopy', 'Examination and removal of colon polyps'),
(7039, 739, 639, '2025-04-12', 'Arthroscopy', 'Minimally invasive surgery for joint problems'),
(7040, 740, 640, '2025-04-13', 'Femur Surgery', 'Repair of fractured femur bone'),
(7041, 741, 641, '2025-04-14', 'Tendon Repair', 'Surgical repair of damaged tendons'),
(7042, 742, 642, '2025-04-15', 'Uterine Fibroid Removal', 'Surgical removal of fibroids from uterus'),
(7043, 743, 643, '2025-04-16', 'Nasal Surgery', 'Correction of deviated septum or nasal blockage'),
(7044, 744, 644, '2025-04-17', 'Spinal Disc Surgery', 'Repair of herniated spinal disc'),
(7045, 745, 645, '2025-04-18', 'Plastic Surgery', 'Cosmetic or reconstructive surgery'),
(7046, 746, 646, '2025-04-19', 'Hemorrhoid Surgery', 'Removal of hemorrhoids causing pain or bleeding'),
(7047, 747, 647, '2025-04-20', 'Testicular Surgery', 'Procedure for testicular condition'),
(7048, 748, 648, '2025-04-21', 'Abdominal Surgery', 'Surgical intervention for abdominal issues'),
(7049, 749, 649, '2025-04-22', 'Tonsil & Adenoid Surgery', 'Removal of tonsils and adenoids for breathing issues'),
(7050, 750, 650, '2025-04-23', 'Wound Debridement', 'Removal of dead tissue from wounds for healing');


select * from surgery

INSERT INTO dietrecommendation (recommendationid, patientid, dietplan, assignedby, assigneddate) VALUES
(8001, 701, 'Diabetic-friendly diet with controlled sugar intake', 'Dr. Davis', '2025-02-28'),
(8002, 702, 'High-protein diet for muscle building', 'Dr. Miller', '2025-02-28'),
(8003, 703, 'Balanced diet with essential vitamins and minerals', 'Dr. Wilson', '2025-02-27'),
(8004, 704, 'Vegetarian diet with plant-based protein sources', 'Dr. Moore', '2025-02-26'),
(8005, 705, 'Heart-healthy diet with omega-3 fatty acids', 'Dr. Taylor', '2025-02-25'),
(8006, 706, 'Low-fat diet with lean meats and fresh fruits', 'Dr. Anderson', '2025-02-24'),
(8007, 707, 'Gluten-free diet with whole foods', 'Dr. Thomas', '2025-02-23'),
(8008, 708, 'Keto diet with healthy fats and moderate proteins', 'Dr. Jackson', '2025-02-22'),
(8009, 709, 'DASH diet to control hypertension', 'Dr. White', '2025-02-21'),
(8010, 710, 'Paleo diet with natural and unprocessed foods', 'Dr. Harris', '2025-02-20'),
(8011, 711, 'Plant-based diet with legumes and vegetables', 'Dr. Martin', '2025-02-19'),
(8012, 712, 'Low-glycemic index diet for diabetes management', 'Dr. Thompson', '2025-02-18'),
(8013, 713, 'Omega-3 rich diet for heart health', 'Dr. Garcia', '2025-02-17'),
(8014, 714, 'Intermittent fasting with nutrient-dense meals', 'Dr. Martinez', '2025-02-16'),
(8015, 715, 'High-iron diet for anemia treatment', 'Dr. Robinson', '2025-02-15'),
(8016, 716, 'Dairy-free diet for lactose intolerance', 'Dr. Clark', '2025-02-14'),
(8017, 717, 'Anti-inflammatory diet with turmeric and ginger', 'Dr. Rodriguez', '2025-02-13'),
(8018, 718, 'Alkaline diet with pH-balancing foods', 'Dr. Lewis', '2025-02-12'),
(8019, 719, 'Raw food diet with fresh fruits and vegetables', 'Dr. Lee', '2025-02-11'),
(8020, 720, 'Prebiotic and probiotic-rich diet for gut health', 'Dr. Walker', '2025-02-10'),
(8021, 721, 'Bone-strengthening diet with calcium and vitamin D', 'Dr. Hall', '2025-02-09'),
(8022, 722, 'Vegan diet with complete plant proteins', 'Dr. Allen', '2025-02-08'),
(8023, 723, 'High-energy diet for athletes', 'Dr. Young', '2025-02-07'),
(8024, 724, 'Low-FODMAP diet for digestive health', 'Dr. Hernandez', '2025-02-06'),
(8025, 725, 'Gout-friendly diet with reduced purine intake', 'Dr. King', '2025-02-05'),
(8026, 726, 'Detox diet with natural cleansing foods', 'Dr. Wright', '2025-02-04'),
(8027, 727, 'Mindful eating plan with portion control', 'Dr. Lopez', '2025-02-03'),
(8028, 728, 'MIND diet for cognitive health', 'Dr. Scott', '2025-02-02'),
(8029, 729, 'Post-surgery healing diet with essential nutrients', 'Dr. Green', '2025-02-01'),
(8030, 730, 'Liver-friendly diet with antioxidants', 'Dr. Adams', '2025-01-31'),
(8031, 731, 'Cancer-prevention diet with leafy greens', 'Dr. Baker', '2025-01-30'),
(8032, 732, 'Balanced pregnancy diet with folic acid', 'Dr. Gonzalez', '2025-01-29'),
(8033, 733, 'Menopause support diet with soy and flaxseeds', 'Dr. Nelson', '2025-01-28'),
(8034, 734, 'Hydrating diet with electrolyte balance', 'Dr. Carter', '2025-01-27'),
(8035, 735, 'Post-chemo recovery diet with high protein', 'Dr. Mitchell', '2025-01-26'),
(8036, 736, 'Postpartum recovery diet for new mothers', 'Dr. Perez', '2025-01-25'),
(8037, 737, 'Digestive health diet with fiber-rich foods', 'Dr. Roberts', '2025-01-24'),
(8038, 738, 'Anti-aging diet with antioxidants', 'Dr. Phillips', '2025-01-23'),
(8039, 739, 'Low-oxalate diet for kidney stone prevention', 'Dr. Evans', '2025-01-22'),
(8040, 740, 'Fertility-boosting diet with healthy fats', 'Dr. Edwards', '2025-01-21'),
(8041, 741, 'Asthma-friendly diet with omega-3s', 'Dr. Collins', '2025-01-20'),
(8042, 742, 'Metabolism-boosting diet with spicy foods', 'Dr. Stewart', '2025-01-19'),
(8043, 743, 'Allergy-friendly diet with minimal triggers', 'Dr. Sanchez', '2025-01-18'),
(8044, 744, 'Thyroid-support diet with iodine-rich foods', 'Dr. Morris', '2025-01-17'),
(8045, 745, 'Hormonal balance diet with whole foods', 'Dr. Rogers', '2025-01-16'),
(8046, 746, 'Kidney-friendly diet with low phosphorus', 'Dr. Reed', '2025-01-15');

select * from dietrecommendation


INSERT INTO intern (internid, firstname, lastname, university, degreeprogram, startdate, enddate, email, phonenumber)
VALUES
(9001, 'Alice', 'Johnson', 'Harvard University', 'Computer Science', '2024-06-01', '2024-12-01', 'alice.johnson@harvard.edu', '1234567890'),
(9002, 'Bob', 'Smith', 'Stanford University', 'Mechanical Engineering', '2024-07-01', '2024-12-31', 'bob.smith@stanford.edu', '1234567891'),
(9003, 'Charlie', 'Brown', 'MIT', 'Electrical Engineering', '2024-06-15', '2024-12-15', 'charlie.brown@mit.edu', '1234567892'),
(9004, 'David', 'Miller', 'Yale University', 'Biomedical Engineering', '2024-07-01', '2024-12-31', 'david.miller@yale.edu', '1234567893'),
(9005, 'Emma', 'Davis', 'Columbia University', 'Finance', '2024-06-10', '2024-12-10', 'emma.davis@columbia.edu', '1234567894'),
(9006, 'Frank', 'Wilson', 'Princeton University', 'Mathematics', '2024-06-20', '2024-12-20', 'frank.wilson@princeton.edu', '1234567895'),
(9007, 'Grace', 'Moore', 'University of Chicago', 'Data Science', '2024-07-01', '2024-12-31', 'grace.moore@uchicago.edu', '1234567896'),
(9008, 'Hannah', 'Anderson', 'Duke University', 'Marketing', '2024-06-05', '2024-12-05', 'hannah.anderson@duke.edu', '1234567897'),
(9009, 'Isaac', 'Taylor', 'Northwestern University', 'Computer Engineering', '2024-07-10', '2024-12-31', 'isaac.taylor@northwestern.edu', '1234567898'),
(9010, 'Jack', 'Harris', 'Cornell University', 'Civil Engineering', '2024-06-25', '2024-12-25', 'jack.harris@cornell.edu', '1234567899'),
(9011, 'Katie', 'Thomas', 'Johns Hopkins University', 'Medicine', '2024-06-01', '2024-12-01', 'katie.thomas@jhu.edu', '1234567800'),
(9012, 'Leo', 'Martin', 'UCLA', 'Economics', '2024-07-01', '2024-12-31', 'leo.martin@ucla.edu', '1234567801'),
(9013, 'Mia', 'Jackson', 'University of Pennsylvania', 'Law', '2024-06-15', '2024-12-15', 'mia.jackson@upenn.edu', '1234567802'),
(9014, 'Nathan', 'White', 'Caltech', 'Physics', '2024-07-01', '2024-12-31', 'nathan.white@caltech.edu', '1234567803'),
(9015, 'Olivia', 'Garcia', 'University of Michigan', 'Political Science', '2024-06-10', '2024-12-10', 'olivia.garcia@umich.edu', '1234567804'),
(9016, 'Paul', 'Martinez', 'New York University', 'Business Administration', '2024-06-20', '2024-12-20', 'paul.martinez@nyu.edu', '1234567805'),
(9017, 'Quinn', 'Rodriguez', 'UC Berkeley', 'Environmental Science', '2024-07-01', '2024-12-31', 'quinn.rodriguez@berkeley.edu', '1234567806'),
(9018, 'Rachel', 'Lopez', 'Carnegie Mellon University', 'Software Engineering', '2024-06-05', '2024-12-05', 'rachel.lopez@cmu.edu', '1234567807'),
(9019, 'Samuel', 'Clark', 'University of Texas', 'Psychology', '2024-07-10', '2024-12-31', 'samuel.clark@utexas.edu', '1234567808'),
(9020, 'Tina', 'Lewis', 'University of Florida', 'Medicine', '2024-06-25', '2024-12-25', 'tina.lewis@ufl.edu', '1234567809'),
(9021, 'Umar', 'Hill', 'Boston University', 'Philosophy', '2024-06-01', '2024-12-01', 'umar.hill@bu.edu', '1234567810'),
(9022, 'Victor', 'Allen', 'Georgia Tech', 'Robotics', '2024-07-01', '2024-12-31', 'victor.allen@gatech.edu', '1234567811'),
(9023, 'Wendy', 'Scott', 'University of Washington', 'Neuroscience', '2024-06-15', '2024-12-15', 'wendy.scott@uw.edu', '1234567812'),
(9024, 'Xavier', 'Green', 'University of Southern California', 'Graphic Design', '2024-07-01', '2024-12-31', 'xavier.green@usc.edu', '1234567813'),
(9025, 'Yasmine', 'Adams', 'University of Wisconsin', 'Education', '2024-06-10', '2024-12-10', 'yasmine.adams@wisc.edu', '1234567814'),
(9026, 'Zane', 'Baker', 'Purdue University', 'Cybersecurity', '2024-06-20', '2024-12-20', 'zane.baker@purdue.edu', '1234567815'),
(9027, 'Anna', 'Gonzalez', 'University of Virginia', 'Public Health', '2024-07-01', '2024-12-31', 'anna.gonzalez@virginia.edu', '1234567816'),
(9028, 'Ben', 'Carter', 'University of Minnesota', 'Anthropology', '2024-06-05', '2024-12-05', 'ben.carter@umn.edu', '1234567817'),
(9029, 'Chloe', 'Mitchell', 'Texas A&M University', 'Aerospace Engineering', '2024-07-10', '2024-12-31', 'chloe.mitchell@tamu.edu', '1234567818'),
(9030, 'Daniel', 'Perez', 'Ohio State University', 'Journalism', '2024-06-25', '2024-12-25', 'daniel.perez@osu.edu', '1234567819'),
(9031, 'Erin', 'Brown', 'University of Arizona', 'Nutrition', '2024-06-01', '2024-12-01', 'erin.brown@arizona.edu', '1234567820'),
(9032, 'Fred', 'Harris', 'University of Utah', 'Forensic Science', '2024-07-01', '2024-12-31', 'fred.harris@utah.edu', '1234567821'),
(9033, 'Gina', 'White', 'University of Colorado', 'Architecture', '2024-06-15', '2024-12-15', 'gina.white@colorado.edu', '1234567822'),
(9034, 'Henry', 'Martin', 'University of Georgia', 'Sociology', '2024-07-01', '2024-12-31', 'henry.martin@uga.edu', '1234567823'),
(9035, 'Isabel', 'Rodgers', 'Indiana University', 'Music', '2024-06-10', '2024-12-10', 'isabel.rodgers@indiana.edu', '1234567824'),
(9036, 'James', 'Nelson', 'University of Kansas', 'Pharmacy', '2024-06-20', '2024-12-20', 'james.nelson@ku.edu', '1234567825');


  select * from intern

 INSERT INTO internassignment (assignmentid, internid, programid, departmentid, supervisorid, assignmentdate) VALUES

(2, 9002, 502, 202, 2002, '2024-01-15'),
(3, 9003, 503, 203, 2003, '2024-03-05'),
(4, 9004, 504, 206, 2004, '2024-02-22'),
(5, 9005, 505, 204, 2005, '2024-01-30'),
(6, 9006, 506, 217, 2006, '2024-02-28'),
(7, 9007, 507, 203, 2007, '2024-03-01'),
(8, 9008, 508, 201, 2008, '2024-01-25'),
(9, 9009, 509, 202, 2009, '2024-02-18'),
(10, 9010, 510, 220, 2010, '2024-03-03'),
(11, 9011, 511, 225, 2011, '2024-02-12'),
(12, 9012, 512, 221, 2012, '2024-01-28'),
(13, 9013, 513, 214, 2013, '2024-03-08'),
(14, 9014, 514, 233, 2014, '2024-02-25'),
(15, 9015, 515, 205, 2015, '2024-01-22'),
(16, 9016, 516, 219, 2016, '2024-03-06'),
(17, 9017, 517, 213, 2017, '2024-02-14'),
(18, 9018, 518, 212, 2018, '2024-01-20'),
(19, 9019, 519, 225, 2019, '2024-02-10'),
(20, 9020, 520, 207, 2020, '2024-03-09'),
(21, 9021, 521, 202, 2021, '2024-02-16'),
(22, 9022, 522, 216, 2022, '2024-01-27'),
(23, 9023, 523, 208, 2023, '2024-02-26');

select * from internassignment

INSERT INTO payment 
(paymentid, patientid, amount, paymentdate, paymentmethod, paymentstatus) 
VALUES
(801, 701, 500.00, '2024-01-15', 'credit card', 'completed'),
(802, 702, 750.50, '2024-02-10', 'online', 'pending'),
(803, 703, 620.75, '2024-03-01', 'cash', 'completed'),
(804, 704, 300.00, '2024-01-25', 'insurance', 'failed'),
(805, 705, 850.00, '2024-02-20', 'credit card', 'completed'),
(806, 706, 430.25, '2024-03-02', 'online', 'pending'),
(807, 707, 710.00, '2024-01-30', 'cash', 'completed'),
(808, 708, 215.00, '2024-02-12', 'insurance', 'failed'),
(809, 709, 980.00, '2024-03-04', 'credit card', 'completed'),
(810, 710, 500.00, '2024-02-05', 'online', 'pending'),
(811, 711, 675.00, '2024-01-17', 'cash', 'completed'),
(812, 712, 245.50, '2024-03-06', 'insurance', 'failed'),
(813, 713, 895.00, '2024-01-22', 'credit card', 'completed'),
(814, 714, 340.00, '2024-02-28', 'online', 'pending'),
(815, 715, 725.00, '2024-03-03', 'cash', 'completed'),
(816, 716, 490.00, '2024-01-29', 'insurance', 'failed'),
(817, 717, 855.00, '2024-02-15', 'credit card', 'completed'),
(818, 718, 410.75, '2024-03-01', 'online', 'pending'),
(819, 719, 630.00, '2024-01-18', 'cash', 'completed'),
(820, 720, 285.00, '2024-02-09', 'insurance', 'failed'),
(821, 721, 970.50, '2024-03-07', 'credit card', 'completed'),
(822, 722, 510.00, '2024-01-23', 'online', 'pending'),
(823, 723, 745.00, '2024-02-14', 'cash', 'completed'),
(824, 724, 390.00, '2024-03-05', 'insurance', 'failed'),
(825, 725, 810.00, '2024-01-31', 'credit card', 'completed'),
(826, 726, 450.50, '2024-02-20', 'online', 'pending'),
(827, 727, 685.00, '2024-03-10', 'cash', 'completed'),
(828, 728, 255.00, '2024-01-27', 'insurance', 'failed'),
(829, 729, 940.00, '2024-02-11', 'credit card', 'completed'),
(830, 730, 520.00, '2024-03-09', 'online', 'pending'),
(831, 731, 775.00, '2024-01-19', 'cash', 'completed'),
(832, 732, 370.00, '2024-02-13', 'insurance', 'failed'),
(833, 733, 865.00, '2024-03-08', 'credit card', 'completed'),
(834, 734, 425.50, '2024-01-26', 'online', 'pending'),
(835, 735, 650.00, '2024-02-16', 'cash', 'completed'),
(836, 736, 280.00, '2024-03-02', 'insurance', 'failed'),
(837, 737, 990.00, '2024-01-21', 'credit card', 'completed'),
(838, 738, 530.00, '2024-02-08', 'online', 'pending'),
(839, 739, 795.00, '2024-03-07', 'cash', 'completed'),
(840, 740, 400.00, '2024-01-24', 'insurance', 'failed'),
(841, 741, 825.00, '2024-02-25', 'credit card', 'completed'),
(842, 742, 460.00, '2024-03-04', 'online', 'pending'),
(843, 743, 700.00, '2024-01-29', 'cash', 'completed'),
(844, 744, 290.00, '2024-02-07', 'insurance', 'failed'),
(845, 745, 935.00, '2024-03-05', 'credit card', 'completed'),
(846, 746, 490.50, '2024-01-28', 'online', 'pending'),
(847, 747, 675.00, '2024-02-12', 'cash', 'completed'),
(848, 748, 315.00, '2024-03-03', 'insurance', 'failed'),
(849, 749, 880.00, '2024-01-30', 'credit card', 'completed'),
(850, 750, 480.00, '2024-02-14', 'online', 'pending');

select *from payment

INSERT INTO genetic_report (report_id, patient_id, test_name, test_date, findings) VALUES
(101, 701, 'Whole Genome Sequencing', '2024-03-01', 'No significant mutations detected.'),
(102, 702, 'BRCA1 & BRCA2 Mutation Analysis', '2024-02-28', 'No pathogenic variants found.'),
(103, 703, 'Cystic Fibrosis Carrier Screening', '2024-02-25', 'Carrier of CFTR mutation.'),
(104, 704, 'Huntington’s Disease Genetic Test', '2024-02-20', 'No expanded CAG repeats detected.'),
(105, 705, 'Lynch Syndrome Genetic Test', '2024-02-18', 'Mismatch repair genes are normal.'),
(106, 706, 'Thalassemia Genetic Test', '2024-02-15', 'Beta-thalassemia minor detected.'),
(107, 707, 'Hereditary Hemochromatosis Test', '2024-02-10', 'H63D heterozygous mutation detected.'),
(108, 708, 'Sickle Cell Disease Test', '2024-02-05', 'HbS mutation not detected.'),
(109, 709, 'Genetic Risk for Alzheimer’s Disease', '2024-02-02', 'APOE E3/E4 genotype detected.'),
(110, 710, 'Marfan Syndrome Genetic Test', '2024-01-29', 'No FBN1 mutations detected.'),
(111, 711, 'Fragile X Syndrome Test', '2024-01-25', 'No expanded CGG repeats detected.'),
(112, 712, 'Parkinson’s Disease Genetic Panel', '2024-01-20', 'LRRK2 mutation not found.'),
(113, 713, 'Spinal Muscular Atrophy Test', '2024-01-15', 'No SMN1 gene deletion detected.'),
(114, 714, 'Ehlers-Danlos Syndrome Test', '2024-01-10', 'No COL5A1 or COL5A2 mutations.'),
(115, 715, 'Breast Cancer Genetic Panel', '2024-01-05', 'Variants of uncertain significance detected.'),
(116, 716, 'Colorectal Cancer Genetic Panel', '2023-12-28', 'No pathogenic variants found.'),
(117, 717, 'Autism Spectrum Disorder Genetics', '2023-12-20', 'No major deletions/duplications detected.'),
(118, 718, 'Hemophilia A Genetic Test', '2023-12-15', 'Factor VIII gene normal.'),
(119, 719, 'Neurofibromatosis Type 1 Test', '2023-12-10', 'NF1 gene mutation detected.'),
(120, 720, 'Turner Syndrome Genetic Test', '2023-12-05', '45,X karyotype detected.'),
(121, 721, 'Down Syndrome Genetic Test', '2023-12-01', 'Trisomy 21 confirmed.'),
(122, 722, 'Duchenne Muscular Dystrophy Test', '2023-11-28', 'DMD exon deletion detected.'),
(123, 723, 'Color Blindness Genetic Test', '2023-11-20', 'X-linked red-green color deficiency detected.'),
(124, 724, 'Wilson’s Disease Genetic Test', '2023-11-15', 'ATP7B gene mutation detected.'),
(125, 725, 'Osteogenesis Imperfecta Test', '2023-11-10', 'COL1A1 mutation detected.'),
(126, 726, 'Tay-Sachs Disease Carrier Screening', '2023-11-05', 'No pathogenic variants found.'),
(127, 727, 'Celiac Disease Genetic Test', '2023-11-01', 'HLA-DQ2 positive.'),
(128, 728, 'Prostate Cancer Genetic Panel', '2023-10-25', 'No BRCA2 mutations detected.'),
(129, 729, 'Obesity-Related Genetic Test', '2023-10-20', 'FTO gene risk variant detected.'),
(130, 730, 'Epilepsy Genetic Panel', '2023-10-15', 'SCN1A mutation detected.'),
(131, 731, 'Depression Genetic Risk Test', '2023-10-10', 'Serotonin transporter gene normal.'),
(132, 732, 'Schizophrenia Genetic Test', '2023-10-05', 'No major CNVs detected.'),
(133, 733, 'Heart Disease Genetic Panel', '2023-10-01', 'MYH7 gene normal.'),
(134, 734, 'Macular Degeneration Genetic Test', '2023-09-28', 'CFH gene risk variant detected.'),
(135, 735, 'Multiple Sclerosis Genetic Test', '2023-09-20', 'HLA-DRB1 risk allele detected.'),
(136, 736, 'Migraine Genetic Test', '2023-09-15', 'No CACNA1A mutations detected.'),
(137, 737, 'Asthma Genetic Risk Panel', '2023-09-10', 'ADAM33 risk variant detected.'),
(138, 738, 'Psoriasis Genetic Test', '2023-09-05', 'HLA-Cw6 positive.'),
(139, 739, 'Crohn’s Disease Genetic Test', '2023-09-01', 'NOD2 risk allele detected.'),
(140, 740, 'Rheumatoid Arthritis Genetic Test', '2023-08-25', 'HLA-DR4 positive.'),
(141, 741, 'Lupus Genetic Test', '2023-08-20', 'PTPN22 gene variant detected.'),
(142, 742, 'Diabetes Type 2 Genetic Risk', '2023-08-15', 'TCF7L2 risk allele detected.'),
(143, 743, 'ALS Genetic Test', '2023-08-10', 'No C9orf72 expansions detected.'),
(144, 744, 'Klinefelter Syndrome Genetic Test', '2023-08-05', '47,XXY karyotype detected.'),
(145, 745, 'Phenylketonuria (PKU) Test', '2023-08-01', 'PAH gene mutation detected.'),
(146, 746, 'G6PD Deficiency Genetic Test', '2023-07-28', 'G6PD enzyme mutation detected.'),
(147, 747, 'Bipolar Disorder Genetic Risk', '2023-07-20', 'CACNA1C gene risk variant detected.'),
(148, 748, 'Lactose Intolerance Genetic Test', '2023-07-15', 'LCT gene mutation detected.'),
(149, 749, 'Ancestry DNA Test', '2023-07-10', 'High European ancestry detected.'),
(150, 750, 'Genetic Fitness Profile', '2023-07-05', 'Enhanced muscle power variant found.');


select * from genetic_report



INSERT INTO genetic_risk_prediction 
(prediction_id, report_id, genetic_condition, risk_level, genetic_marker, predicted_by, prediction_date) 
VALUES
(50, 101, 'Breast Cancer', 'Moderate', 'BRCA1 mutation', 'AI System', '2024-03-05'),
(51, 102, 'Alzheimer’s Disease', 'High', 'APOE E4 allele', 'Geneticist', '2024-03-06'),
(52, 103, 'Cystic Fibrosis', 'Low', 'CFTR gene mutation', 'AI System', '2024-03-07'),
(53, 104, 'Huntington’s Disease', 'High', 'HTT gene mutation', 'Geneticist', '2024-03-08'),
(54, 105, 'Lynch Syndrome', 'Moderate', 'MLH1 mutation', 'AI System', '2024-03-09'),
(55, 106, 'Thalassemia', 'Low', 'HBB gene mutation', 'Geneticist', '2024-03-10'),
(56, 107, 'Hemochromatosis', 'Moderate', 'HFE gene mutation', 'AI System', '2024-03-11'),
(57, 108, 'Sickle Cell Anemia', 'High', 'HbS mutation', 'Geneticist', '2024-03-12'),
(58, 109, 'Parkinson’s Disease', 'Moderate', 'LRRK2 mutation', 'AI System', '2024-03-13'),
(59, 110, 'Marfan Syndrome', 'High', 'FBN1 mutation', 'Geneticist', '2024-03-14'),
(60, 111, 'Fragile X Syndrome', 'Low', 'FMR1 gene mutation', 'AI System', '2024-03-15'),
(61, 112, 'Spinal Muscular Atrophy', 'High', 'SMN1 deletion', 'Geneticist', '2024-03-16'),
(62, 113, 'Ehlers-Danlos Syndrome', 'Moderate', 'COL5A1 mutation', 'AI System', '2024-03-17'),
(63, 114, 'Colorectal Cancer', 'Moderate', 'APC gene mutation', 'Geneticist', '2024-03-18'),
(64, 115, 'Autism Spectrum Disorder', 'Low', 'SHANK3 gene variant', 'AI System', '2024-03-19'),
(65, 116, 'Hemophilia A', 'High', 'F8 gene mutation', 'Geneticist', '2024-03-20'),
(66, 117, 'Neurofibromatosis', 'Moderate', 'NF1 gene mutation', 'AI System', '2024-03-21'),
(67, 118, 'Down Syndrome', 'High', 'Trisomy 21', 'Geneticist', '2024-03-22'),
(68, 119, 'Duchenne Muscular Dystrophy', 'High', 'DMD gene deletion', 'AI System', '2024-03-23'),
(69, 120, 'Wilson’s Disease', 'Moderate', 'ATP7B mutation', 'Geneticist', '2024-03-24'),
(70, 121, 'Tay-Sachs Disease', 'Low', 'HEXA gene mutation', 'AI System', '2024-03-25'),
(71, 122, 'Celiac Disease', 'Moderate', 'HLA-DQ2 allele', 'Geneticist', '2024-03-26'),
(72, 123, 'Prostate Cancer', 'Moderate', 'HOXB13 gene variant', 'AI System', '2024-03-27'),
(73, 124, 'Obesity Risk', 'Low', 'FTO gene variant', 'Geneticist', '2024-03-28'),
(74, 125, 'Epilepsy', 'Moderate', 'SCN1A mutation', 'AI System', '2024-03-29'),
(75, 126, 'Depression Risk', 'Low', 'SLC6A4 gene variant', 'Geneticist', '2024-03-30'),
(76, 127, 'Schizophrenia', 'High', 'DISC1 mutation', 'AI System', '2024-03-31'),
(77, 128, 'Heart Disease', 'Moderate', 'MYH7 gene mutation', 'Geneticist', '2024-04-01'),
(78, 129, 'Macular Degeneration', 'Moderate', 'CFH gene mutation', 'AI System', '2024-04-02'),
(79, 130, 'Multiple Sclerosis', 'Low', 'HLA-DRB1 risk allele', 'Geneticist', '2024-04-03'),
(80, 131, 'Migraine Susceptibility', 'Moderate', 'CACNA1A mutation', 'AI System', '2024-04-04'),
(81, 132, 'Asthma Risk', 'Low', 'ADAM33 gene variant', 'Geneticist', '2024-04-05'),
(82, 133, 'Psoriasis', 'Moderate', 'HLA-Cw6 allele', 'AI System', '2024-04-06'),
(83, 134, 'Crohn’s Disease', 'High', 'NOD2 gene mutation', 'Geneticist', '2024-04-07'),
(84, 135, 'Rheumatoid Arthritis', 'Moderate', 'HLA-DR4 allele', 'AI System', '2024-04-08'),
(85, 136, 'Lupus Risk', 'Low', 'PTPN22 gene variant', 'Geneticist', '2024-04-09'),
(86, 137, 'Diabetes Type 2', 'High', 'TCF7L2 gene mutation', 'AI System', '2024-04-10'),
(87, 138, 'ALS', 'Moderate', 'C9orf72 expansion', 'Geneticist', '2024-04-11'),
(88, 139, 'Klinefelter Syndrome', 'High', '47,XXY karyotype', 'AI System', '2024-04-12'),
(89, 140, 'Phenylketonuria', 'Low', 'PAH gene mutation', 'Geneticist', '2024-04-13'),
(90, 141, 'G6PD Deficiency', 'Moderate', 'G6PD enzyme mutation', 'AI System', '2024-04-14'),
(91, 142, 'Bipolar Disorder', 'Low', 'CACNA1C gene variant', 'Geneticist', '2024-04-15'),
(92, 143, 'Lactose Intolerance', 'Moderate', 'LCT gene mutation', 'AI System', '2024-04-16'),
(93, 144, 'Ancestry DNA Test', 'Low', 'European ancestry markers', 'Geneticist', '2024-04-17'),
(94, 145, 'Athletic Performance', 'Moderate', 'ACTN3 gene variant', 'AI System', '2024-04-18'),
(95, 146, 'Longevity Genes', 'Low', 'FOXO3 gene variant', 'Geneticist', '2024-04-19'),
(96, 147, 'Cognitive Ability Genes', 'Moderate', 'CHRM2 gene variant', 'AI System', '2024-04-20'),
(97, 148, 'Muscle Growth Potential', 'Low', 'MSTN gene variant', 'Geneticist', '2024-04-21'),
(98, 149, 'Eye Color Prediction', 'Low', 'OCA2 gene variant', 'AI System', '2024-04-22'),
(99, 150, 'Genetic Fitness Score', 'Moderate', 'PPARGC1A gene variant', 'Geneticist', '2024-04-23'),
(100, 101, 'Height Potential', 'Moderate', 'GH1 gene variant', 'AI System', '2024-04-24');

select * from genetic_risk_prediction

ALTER TABLE onlineappointment NOCHECK CONSTRAINT CK__onlineapp__appoi__32AB8735;

INSERT INTO onlineappointment 
(onlineappointmentid, patientid, doctorid, appointmentdate, appointmenttime, status, paymentid) 
VALUES
(1, 701, 601, '2025-03-08', '09:00:00', 'scheduled', 801),
(2, 702, 602, '2025-03-09', '10:30:00', 'scheduled', 802),
(3, 703, 603, '2025-03-10', '11:00:00', 'completed', 803),
(4, 704, 604, '2025-03-11', '14:00:00', 'canceled', NULL),
(5, 705, 605, '2025-03-12', '15:30:00', 'scheduled', 805),
(6, 706, 606, '2025-03-13', '16:00:00', 'completed', 806),
(7, 707, 607, '2025-03-14', '09:30:00', 'scheduled', 807),
(8, 708, 608, '2025-03-15', '10:00:00', 'canceled', NULL),
(9, 709, 609, '2025-03-16', '12:00:00', 'completed', 809),
(10, 710, 610, '2025-03-17', '13:30:00', 'scheduled', 810),
(11, 711, 611, '2025-03-18', '14:30:00', 'scheduled', 811),
(12, 712, 612, '2025-03-19', '16:45:00', 'completed', 812),
(13, 713, 613, '2025-03-20', '09:15:00', 'canceled', NULL),
(14, 714, 614, '2025-03-21', '11:45:00', 'scheduled', 814),
(15, 715, 615, '2025-03-22', '12:30:00', 'completed', 815),
(16, 716, 616, '2025-03-23', '15:15:00', 'scheduled', 816),
(17, 717, 617, '2025-03-24', '08:45:00', 'canceled', NULL),
(18, 718, 618, '2025-03-25', '13:00:00', 'completed', 818),
(19, 719, 619, '2025-03-26', '09:30:00', 'scheduled', 819),
(20, 720, 620, '2025-03-27', '10:15:00', 'scheduled', 820),
(21, 721, 621, '2025-03-28', '14:00:00', 'completed', 821),
(22, 722, 622, '2025-03-29', '11:00:00', 'scheduled', 822),
(23, 723, 623, '2025-03-30', '16:30:00', 'canceled', NULL),
(24, 724, 624, '2025-03-31', '09:00:00', 'scheduled', 824),
(25, 725, 625, '2025-04-01', '10:45:00', 'completed', 825),
(26, 726, 626, '2025-04-02', '12:15:00', 'scheduled', 826),
(27, 727, 627, '2025-04-03', '13:45:00', 'canceled', NULL),
(28, 728, 628, '2025-04-04', '15:00:00', 'scheduled', 828),
(29, 729, 629, '2025-04-05', '10:00:00', 'completed', 829),
(30, 730, 630, '2025-04-06', '14:15:00', 'scheduled', 830),
(31, 731, 631, '2025-04-07', '09:45:00', 'scheduled', 831),
(32, 732, 632, '2025-04-08', '12:30:00', 'completed', 832),
(33, 733, 633, '2025-04-09', '16:15:00', 'canceled', NULL),
(34, 734, 634, '2025-04-10', '11:30:00', 'scheduled', 834),
(35, 735, 635, '2025-04-11', '13:00:00', 'completed', 835);

select * from onlineappointment


INSERT INTO consultationlink (linkid, onlineappointmentid, meetingurl, accesscode) VALUES
(251, 1, 'https://meet.example.com/abc123', 'AC123XYZ'),
(252, 2, 'https://meet.example.com/def456', 'BC234YZA'),
(253, 3, 'https://meet.example.com/ghi789', 'CD345ZAB'),
(254, 4, 'https://meet.example.com/jkl012', 'DE456ABC'),
(255, 5, 'https://meet.example.com/mno345', 'EF567BCD'),
(256, 6, 'https://meet.example.com/pqr678', 'FG678CDE'),
(257, 7, 'https://meet.example.com/stu901', 'GH789DEF'),
(258, 8, 'https://meet.example.com/vwx234', 'HI890EFG'),
(259, 9, 'https://meet.example.com/yza567', 'IJ901FGH'),
(260, 10, 'https://meet.example.com/bcd890', 'JK012GHI'),
(261, 11, 'https://meet.example.com/efg123', 'KL123HIJ'),
(262, 12, 'https://meet.example.com/hij456', 'LM234IJK'),
(263, 13, 'https://meet.example.com/klm789', 'MN345JKL'),
(264, 14, 'https://meet.example.com/nop012', 'NO456KLM'),
(265, 15, 'https://meet.example.com/qrs345', 'OP567LMN'),
(266, 16, 'https://meet.example.com/tuv678', 'PQ678MNO'),
(267, 17, 'https://meet.example.com/wxy901', 'QR789NOP'),
(268, 18, 'https://meet.example.com/zab234', 'RS890OPQ'),
(269, 19, 'https://meet.example.com/cde567', 'ST901PQR'),
(270, 20, 'https://meet.example.com/fgh890', 'TU012QRS'),
(271, 21, 'https://meet.example.com/ijk123', 'UV123RST'),
(272, 22, 'https://meet.example.com/lmn456', 'VW234STU'),
(273, 23, 'https://meet.example.com/opq789', 'WX345TUV'),
(274, 24, 'https://meet.example.com/rst012', 'YZ456UVW'),
(275, 25, 'https://meet.example.com/uvw345', 'ZA567VWX'),
(276, 26, 'https://meet.example.com/xyz678', 'AB678WXY'),
(277, 27, 'https://meet.example.com/abc901', 'BC789XYZ'),
(278, 28, 'https://meet.example.com/def234', 'CD890YZA'),
(279, 29, 'https://meet.example.com/ghi567', 'DE901ZAB'),
(280, 30, 'https://meet.example.com/jkl890', 'EF012ABC');

select * from consultationlink

INSERT INTO medicalhistory (historyid, patientid, diagnosis, treatmenthistory, allergydetails) VALUES
(351, 701, 'Hypertension', 'Prescribed beta-blockers, lifestyle modifications', 'None'),
(352, 702, 'Diabetes Type 2', 'Insulin therapy, dietary management', 'Peanuts'),
(353, 703, 'Asthma', 'Inhaler use, allergy avoidance', 'Dust, Pollen'),
(354, 704, 'Migraine', 'Pain management, stress reduction', 'Chocolate'),
(355, 705, 'Chronic Back Pain', 'Physiotherapy, pain relievers', 'None'),
(356, 706, 'High Cholesterol', 'Statins prescribed, dietary changes', 'Shellfish'),
(357, 707, 'Anemia', 'Iron supplements, improved diet', 'None'),
(358, 708, 'Seasonal Allergies', 'Antihistamines prescribed', 'Pollen, Dust'),
(359, 709, 'Gastric Ulcer', 'Proton pump inhibitors, dietary changes', 'Spicy Foods'),
(360, 710, 'Arthritis', 'Pain management, physical therapy', 'None'),
(361, 711, 'Depression', 'Counseling, antidepressants', 'None'),
(362, 712, 'Hypertension', 'Medication and salt reduction', 'None'),
(363, 713, 'Hyperthyroidism', 'Antithyroid medication', 'None'),
(364, 714, 'Gout', 'Uric acid control, pain relievers', 'Red Meat'),
(365, 715, 'Osteoporosis', 'Calcium and Vitamin D supplements', 'None'),
(366, 716, 'Pneumonia', 'Antibiotic treatment', 'None'),
(367, 717, 'Kidney Stones', 'Hydration, dietary changes', 'None'),
(368, 718, 'Eczema', 'Topical steroids, skincare routine', 'Dust, Soaps'),
(369, 719, 'Sinusitis', 'Decongestants, nasal sprays', 'None'),
(370, 720, 'Bronchitis', 'Cough suppressants, antibiotics', 'None'),
(371, 721, 'GERD', 'Acid reducers, dietary adjustments', 'Caffeine'),
(372, 722, 'Allergic Rhinitis', 'Antihistamines, nasal spray', 'Pollen'),
(373, 723, 'Hypothyroidism', 'Thyroid hormone replacement', 'None'),
(374, 724, 'Vertigo', 'Vestibular therapy, medications', 'None'),
(375, 725, 'Psoriasis', 'Topical ointments, UV therapy', 'None'),
(376, 726, 'COPD', 'Bronchodilators, oxygen therapy', 'None'),
(377, 727, 'Hepatitis B', 'Antiviral medication', 'None'),
(378, 728, 'Gallstones', 'Surgical removal, dietary changes', 'None'),
(379, 729, 'Epilepsy', 'Anticonvulsant medication', 'None'),
(380, 730, 'Celiac Disease', 'Gluten-free diet', 'Wheat, Barley'),
(381, 731, 'Menstrual Disorders', 'Hormonal treatment, lifestyle changes', 'None'),
(382, 732, 'Liver Cirrhosis', 'Lifestyle changes, medication', 'Alcohol'),
(383, 733, 'Stroke', 'Rehabilitation, blood thinners', 'None'),
(384, 734, 'Parkinson’s Disease', 'Dopamine therapy, physiotherapy', 'None'),
(385, 735, 'Anxiety Disorder', 'Cognitive behavioral therapy, medication', 'None'),
(386, 736, 'Tuberculosis', 'Long-term antibiotic therapy', 'None'),
(387, 737, 'Heart Failure', 'Diuretics, ACE inhibitors', 'None'),
(388, 738, 'Kidney Disease', 'Dialysis, dietary control', 'None'),
(389, 739, 'Sleep Apnea', 'CPAP therapy, weight management', 'None'),
(390, 740, 'Multiple Sclerosis', 'Immunosuppressants, physical therapy', 'None'),
(391, 741, 'Prostate Enlargement', 'Medication, lifestyle changes', 'None'),
(392, 742, 'Pancreatitis', 'Pain management, enzyme supplements', 'Alcohol'),
(393, 743, 'Alzheimer’s Disease', 'Memory care, supportive therapy', 'None'),
(394, 744, 'Ulcerative Colitis', 'Anti-inflammatory drugs, diet modifications', 'Dairy'),
(395, 745, 'Rheumatoid Arthritis', 'Anti-inflammatory drugs, joint therapy', 'None'),
(396, 746, 'Sciatica', 'Physiotherapy, pain relief', 'None'),
(397, 747, 'Varicose Veins', 'Compression therapy, surgery', 'None'),
(398, 748, 'Gastritis', 'Acid reducers, dietary changes', 'Spicy Foods'),
(399, 749, 'ACL Injury', 'Rehabilitation, surgery if needed', 'None'),
(400, 750, 'Hearing Loss', 'Hearing aids, therapy', 'None');

select * from medicalhistory




-- 1. Get insurance providers that offer coverage for "health"  
SELECT * FROM insurance WHERE coveragedetails LIKE '%health%';

-- 2. Find insurance with policy numbers starting with "POL1001"  
SELECT * FROM insurance WHERE policynumber LIKE 'POL1001%';

-- 3. Get a count of total insurance providers  
SELECT COUNT(*) AS total_insurance_providers FROM insurance;

-- 4. Retrieve distinct insurance providers  
SELECT DISTINCT insuranceprovider FROM insurance;

-- 5. Retrieve insurance details for a specific provider (e.g., 'Aetna')  
SELECT * FROM insurance WHERE insuranceprovider = 'Aetna';

-- 6. Sort insurance policies in descending order of insurance ID  
SELECT * FROM insurance ORDER BY insuranceid DESC;

--7. Get policies where the provider name starts with "A"  
SELECT * FROM insurance WHERE insuranceprovider LIKE 'A%';

-- 8. Update the coverage details for a specific insurance policy  
UPDATE insurance SET coveragedetails = 'Updated comprehensive coverage for all cases' WHERE policynumber = 'POL10001';

-- 9. Change the insurance provider name for a specific policy  
UPDATE insurance SET insuranceprovider = 'New Health Insurance' WHERE policynumber = 'POL10002';

-- 10. Update multiple insurance policies that mention "auto" to specify "car insurance"  
UPDATE insurance SET coveragedetails = 'Comprehensive car insurance' WHERE coveragedetails LIKE '%auto%';

-- 11. Increase policy numbers by appending '-NEW' for providers starting with "A"  
UPDATE insurance SET policynumber = CONCAT(policynumber, '-NEW') WHERE insuranceprovider LIKE 'A%';

-- 12. Modify coverage details for policies with IDs greater than 30  
UPDATE insurance SET coveragedetails = 'Extended benefits and additional coverage' WHERE insuranceid > 30;

-- 13. Delete an insurance record based on its policy number  
DELETE FROM insurance WHERE policynumber = 'POL10050';

-- 14. Remove all insurance records where the provider contains 'Reinsurance'  
DELETE FROM insurance WHERE insuranceprovider LIKE '%Reinsurance%';

-- 15. Retrieve patients along with their insurance details  
SELECT p.patientid, p.firstname, p.lastname, i.insuranceprovider, i.policynumber  
FROM patient p  
JOIN insurance i ON p.insuranceid = i.insuranceid;

-- 16. List appointments with patients' insurance details  
SELECT a.appointmentid, p.firstname, p.lastname, i.insuranceprovider, i.policynumber  
FROM appointment a  
JOIN patient p ON a.patientid = p.patientid  
JOIN insurance i ON p.insuranceid = i.insuranceid;

-- 17. Count the number of policies provided by each insurance provider
SELECT insuranceprovider, COUNT(*) AS total_policies
FROM insurance
GROUP BY insuranceprovider;

-- 18. Retrieve the total number of unique insurance providers
SELECT COUNT(DISTINCT insuranceprovider) AS unique_providers FROM insurance;

-- 19. Get policies with coverage details that mention either "health" or "life"
SELECT * FROM insurance
WHERE coveragedetails LIKE '%health%' OR coveragedetails LIKE '%life%';

-- 20. Retrieve insurance policies with provider names containing more than one word
SELECT * FROM insurance
WHERE insuranceprovider LIKE '% %';

select * from insurance


-- 22. Retrieve doctors who have at least one patient with an insurance policy
SELECT DISTINCT d.doctorid, d.firstname, d.lastname, i.insuranceprovider
FROM doctor d
JOIN appointment a ON d.doctorid = a.doctorid
JOIN patient p ON a.patientid = p.patientid
JOIN insurance i ON p.insuranceid = i.insuranceid;

-- 23. Update all policies that mention "Medicare" to include "Senior Citizen Coverage"
UPDATE insurance
SET coveragedetails = CONCAT(coveragedetails, ' | Senior Citizen Coverage')
WHERE coveragedetails LIKE '%Medicare%';

-- 24. Append " - Verified" to all insurance provider names that have more than one policy
UPDATE insurance
SET insuranceprovider = CONCAT(insuranceprovider, ' - Verified')
WHERE insuranceprovider IN (
    SELECT insuranceprovider FROM insurance GROUP BY insuranceprovider HAVING COUNT(*) > 1
);

-- 25. Delete all policies from providers that contain the word "Financial" in their name
DELETE FROM insurance WHERE insuranceprovider LIKE '%Financial%';


 SELECT * FROM emergencycontact WHERE relationship LIKE '%Friend%';


SELECT COUNT(*) AS total_contacts FROM emergencycontact;

SELECT * FROM emergencycontact WHERE contactname LIKE 'A%';

SELECT * FROM emergencycontact 
WHERE relationship IN ('Father', 'Mother', 'Spouse', 'Son', 'Daughter', 'Brother', 'Sister');

UPDATE emergencycontact 
SET phonenumber = '+919876543210' 
WHERE contactid = 105;

SELECT * FROM emergencycontact ORDER BY contactname ASC;

SELECT * FROM emergencycontact WHERE relationship = 'Neighbor';

DELETE FROM emergencycontact WHERE contactid = 150;

SELECT DISTINCT relationship FROM emergencycontact;

SELECT * FROM emergencycontact WHERE phonenumber LIKE '%5';

SELECT * FROM emergencycontact WHERE contactname LIKE '%Kumar%';

SELECT relationship, COUNT(*) AS total_contacts 
FROM emergencycontact 
GROUP BY relationship 
ORDER BY total_contacts DESC;

SELECT * FROM emergencycontact WHERE phonenumber LIKE '+91981%';

SELECT * FROM emergencycontact WHERE relationship LIKE '%in-Law%';

SELECT * FROM emergencycontact WHERE relationship IN ('Colleague', 'Co-worker');

SELECT COUNT(*) AS total_departments FROM department;

SELECT * FROM department WHERE departmentname LIKE 'P%';

SELECT * FROM department ORDER BY departmentname ASC;

SELECT * FROM department WHERE departmentname LIKE '%Surgery%';



UPDATE department 
SET departmentname = 'ENT' 
WHERE departmentid = 215;


SELECT * FROM department WHERE departmentname LIKE '%Medicine%';

SELECT departmentname FROM department;


SELECT * FROM department WHERE departmentid BETWEEN 210 AND 220;
49.
SELECT * FROM department WHERE departmentname LIKE '%Medical%' OR departmentname LIKE '%Health%';
50.
SELECT * FROM department WHERE departmentname IN ('Homeopathy', 'Ayurveda', 'Unani Medicine');

SELECT * FROM department WHERE departmentname LIKE '%Care%';

SELECT * FROM department WHERE departmentname LIKE '% %';



SELECT * FROM department ORDER BY departmentid DESC;


SELECT COUNT(*) AS total_suppliers FROM supplier;

SELECT * FROM supplier WHERE suppliername LIKE 'Medi%';

SELECT * FROM supplier ORDER BY suppliername ASC;


SELECT * FROM supplier WHERE contactperson LIKE 'A%';

SELECT * FROM supplier WHERE phonenumber LIKE '+91-98%';

UPDATE supplier 
SET email = 'newemail@sunrisemed.com' 
WHERE supplierid = 305;

DELETE FROM supplier WHERE supplierid = 350;

SELECT * FROM supplier WHERE contactperson LIKE '%Kumar%';

SELECT * FROM supplier WHERE suppliername LIKE '% %';

SELECT * FROM supplier WHERE email LIKE '%.com';

SELECT * FROM supplier WHERE suppliername LIKE '%Care%';


SELECT * FROM supplier WHERE supplierid BETWEEN 310 AND 320;

SELECT suppliername, contactperson FROM supplier;

SELECT * FROM supplier WHERE suppliername LIKE '%Health%' OR suppliername LIKE '%Med%';

SELECT * FROM supplier ORDER BY supplierid DESC;

SELECT * FROM supplier WHERE email IS NULL;

SELECT COUNT(*) AS total_tests FROM labtest;

SELECT * FROM labtest WHERE cost > 1000;
72.
SELECT * FROM labtest WHERE testname LIKE 'H%';
73.
SELECT * FROM labtest WHERE testname LIKE '%Blood%';

SELECT * FROM labtest WHERE cost BETWEEN 500 AND 1500;

UPDATE labtest 
SET cost = 850.00 
WHERE testname = 'Lipid Profile';


SELECT testname, cost FROM labtest ORDER BY cost DESC;


SELECT AVG(cost) AS average_cost FROM labtest;

SELECT * FROM labtest WHERE testname LIKE '%Vitamin%';

SELECT * FROM labtest WHERE testdescription LIKE '%cancer%';

SELECT * FROM labtest WHERE cost > (SELECT AVG(cost) FROM labtest);

SELECT testname, testdescription FROM labtest;

SELECT COUNT(*) AS expensive_tests FROM labtest WHERE cost > 2000;

SELECT * FROM labtest ORDER BY testname ASC;

SELECT * FROM labtest WHERE testname LIKE '%Test%' OR testname LIKE '%Panel%';

SELECT COUNT(*) AS total_payments FROM payment;
86.
SELECT * FROM payment WHERE amount > 800;

SELECT * FROM payment WHERE paymentmethod = 'credit card';

SELECT * FROM payment WHERE paymentstatus = 'pending';

SELECT * FROM payment WHERE paymentdate < '2024-02-01';

UPDATE payment 
SET paymentstatus = 'completed' 
WHERE paymentid = 802;

DELETE FROM payment WHERE paymentid = 850;

SELECT paymentid, amount FROM payment ORDER BY amount DESC;

SELECT AVG(amount) AS average_amount FROM payment;

SELECT * FROM payment WHERE paymentmethod IN ('cash', 'credit card');

SELECT * FROM payment WHERE amount BETWEEN 500 AND 1000;

SELECT * FROM payment WHERE paymentstatus = 'failed';

SELECT * FROM payment WHERE patientid = 710;

SELECT SUM(amount) AS total_received FROM payment WHERE paymentstatus = 'completed';

SELECT * FROM payment WHERE paymentdate BETWEEN '2024-03-01' AND '2024-03-31';

SELECT paymentmethod, COUNT(*) AS total_payments FROM payment GROUP BY paymentmethod;

SELECT * FROM patient WHERE lastname = 'Singh';

SELECT * FROM patient WHERE gender = 'f';

SELECT * FROM patient WHERE dateofbirth < '1990-01-01';

SELECT * FROM patient WHERE insuranceid > 10;

SELECT COUNT(*) FROM patient WHERE address LIKE '%Mumbai%';

SELECT DISTINCT insuranceid FROM patient;

SELECT * FROM patient ORDER BY lastname ASC;

SELECT * FROM patient WHERE emergencycontactid IS NOT NULL;

SELECT * FROM payment WHERE paymentstatus = 'completed';

SELECT SUM(amount) AS total_amount FROM payment;

SELECT * FROM payment WHERE paymentmethod = 'credit card';

SELECT * FROM payment WHERE paymentstatus = 'pending';

SELECT * FROM payment WHERE amount > 800;

SELECT AVG(amount) AS average_amount FROM payment;

SELECT COUNT(*) FROM payment WHERE paymentstatus = 'failed';

SELECT * FROM doctor WHERE specialization = 'Cardiologist';

SELECT COUNT(*) AS total_doctors FROM doctor;

SELECT DISTINCT specialization FROM doctor;

SELECT * FROM doctor ORDER BY lastname ASC;

SELECT * FROM doctor WHERE departmentid = 210;

SELECT specialization, COUNT(*) AS doctor_count FROM doctor GROUP BY specialization;

SELECT * FROM doctor WHERE firstname LIKE 'A%';

SELECT * FROM doctor WHERE lastname LIKE '%i';

SELECT * FROM doctor WHERE email LIKE '%hospital%';

SELECT * FROM doctor WHERE departmentid <> 205;

SELECT * FROM doctor WHERE phonenumber LIKE '+91-98100000%';

SELECT COUNT(DISTINCT departmentid) AS total_departments FROM doctor;

SELECT * FROM doctor WHERE email LIKE '%.com';

SELECT * FROM doctor WHERE departmentid IN (201, 202, 203);

SELECT * FROM doctor WHERE firstname LIKE '%ee%';

SELECT * FROM doctor WHERE doctorid BETWEEN 610 AND 620;

SELECT departmentid, COUNT(*) AS doctor_count FROM doctor GROUP BY departmentid;

SELECT * FROM internshipprogram WHERE duration = '6 months';

SELECT COUNT(*) AS total_programs FROM internshipprogram;

SELECT * FROM internshipprogram ORDER BY programname ASC;

SELECT DISTINCT duration FROM internshipprogram;

SELECT * FROM internshipprogram WHERE duration IN ('12 months');

SELECT * FROM internshipprogram WHERE programname LIKE '%Medicine%';

SELECT * FROM internshipprogram WHERE description LIKE '%patient care%';

SELECT COUNT(*) AS total_12_months FROM internshipprogram WHERE duration = '12 months';

SELECT * FROM internshipprogram WHERE programid BETWEEN 520 AND 540;

SELECT * FROM internshipprogram WHERE programname LIKE '%Therapy%';

SELECT * FROM internshipprogram WHERE programname LIKE '%Surgery%';

SELECT COUNT(*) AS count_5_months FROM internshipprogram WHERE duration = '5 months';

SELECT * FROM internshipprogram WHERE programname LIKE 'P%';

SELECT * FROM internshipprogram WHERE programname LIKE '%Engineering%' OR programname LIKE '%IT%';

SELECT * FROM internshipprogram WHERE description IS NOT NULL;

SELECT duration, COUNT(*) AS count_per_duration FROM internshipprogram GROUP BY duration;

SELECT * FROM dietrecommendation WHERE patientid = 701;

SELECT * FROM dietrecommendation WHERE assignedby = 'Dr. Davis';

SELECT * FROM dietrecommendation WHERE assigneddate > '2025-02-01';
SELECT COUNT(*) AS total_recommendations FROM dietrecommendation;

SELECT assignedby, COUNT(*) AS total_recommendations FROM dietrecommendation GROUP BY assignedby;

SELECT MIN(assigneddate) AS earliest_date FROM dietrecommendation;

SELECT MAX(assigneddate) AS latest_date FROM dietrecommendation;

SELECT COUNT(DISTINCT patientid) AS unique_patients FROM dietrecommendation;

SELECT * FROM dietrecommendation WHERE dietplan LIKE '%diabetes%';

SELECT * FROM dietrecommendation WHERE dietplan LIKE '%heart%';

SELECT * FROM dietrecommendation WHERE dietplan LIKE '%low-fat%' OR dietplan LIKE '%low-glycemic%';

SELECT * FROM dietrecommendation WHERE assigneddate BETWEEN '2025-01-15' AND '2025-02-10';

SELECT * FROM dietrecommendation WHERE dietplan LIKE '%lactose%';

SELECT * FROM dietrecommendation d1
WHERE assigneddate = (SELECT MAX(assigneddate) FROM dietrecommendation d2 WHERE d1.patientid = d2.patientid);

SELECT * FROM appointment WHERE status = 'scheduled';

SELECT * FROM appointment WHERE status = 'completed';

SELECT * FROM appointment WHERE status = 'canceled';

SELECT * FROM appointment WHERE patientid = 701;

SELECT * FROM appointment WHERE doctorid = 601;

SELECT * FROM appointment WHERE doctorid = 601 AND appointmentdate > '2025-04-01';

SELECT * FROM appointment WHERE appointmentdate = '2025-04-15';

SELECT COUNT(*) AS total_appointments FROM appointment;

SELECT status, COUNT(*) AS count FROM appointment GROUP BY status;

SELECT doctorid, COUNT(*) AS total_appointments FROM appointment GROUP BY doctorid;

SELECT * FROM internassignment WHERE internid = 9002;

SELECT * FROM internassignment WHERE programid = 502;

SELECT * FROM internassignment WHERE departmentid = 202;

SELECT * FROM internassignment WHERE supervisorid = 2002;

SELECT * FROM internassignment WHERE assignmentdate < '2024-02-01';

SELECT * FROM internassignment WHERE assignmentdate BETWEEN '2024-02-01' AND '2024-02-29';

SELECT * FROM internassignment WHERE departmentid = 202 ORDER BY assignmentdate DESC;

SELECT COUNT(*) AS total_assignments FROM internassignment;

SELECT departmentid, COUNT(*) AS total_assignments FROM internassignment GROUP BY departmentid;

SELECT * FROM internshipprogram 
WHERE duration = (SELECT MAX(duration) FROM internshipprogram);

SELECT * FROM doctor 
WHERE departmentid = (SELECT departmentid FROM doctor WHERE firstname = 'Amit' AND lastname = 'Sharma');


SELECT * FROM doctor 
WHERE doctorid = (SELECT MIN(doctorid) FROM doctor);

SELECT COUNT(*) FROM doctor 
WHERE departmentid = (SELECT departmentid FROM doctor WHERE firstname = 'Neha' AND lastname = 'Gupta');



SELECT * 
FROM labtest 
WHERE cost = (SELECT MAX(cost) FROM labtest);


SELECT * 
FROM labtest 
WHERE cost > (SELECT AVG(cost) FROM labtest);


SELECT COUNT(*) 
FROM labtest 
WHERE cost > (SELECT cost FROM labtest WHERE testname = 'Thyroid Profile (T3, T4, TSH)');


/*Find all interns with their university and assigned program details*/
SELECT i.internid, i.firstname, i.lastname, i.university, ip.programname
FROM intern i
JOIN internassignment ia ON i.internid = ia.internid
JOIN internshipprogram ip ON ia.programid = ip.programid;


/*Retrieve all patients with their insurance provider and coverage details.*/
SELECT p.patientid, p.firstname, p.lastname, i.insuranceprovider, i.coveragedetails
FROM patient p
JOIN insurance i ON p.insuranceid = i.insuranceid;

/* List all consultation links with online appointment details.*/

SELECT cl.linkid, oa.onlineappointmentid, oa.appointmentdate, cl.meetingurl, cl.accesscode
FROM consultationlink cl
JOIN onlineappointment oa ON cl.onlineappointmentid = oa.onlineappointmentid;
/*Find all genetic risk predictions with patient names and genetic conditions.*/
SELECT grp.prediction_id,  p.lastname, grp.genetic_condition, grp.risk_level
FROM genetic_risk_prediction grp
JOIN genetic_report gr ON grp.report_id = gr.report_id
JOIN patient p ON gr.patient_id = p.patientid;
/*Retrieve all staff members along with their department names.*/   
SELECT s.staffid, s.firstname, s.lastname, d.departmentname
FROM staff s
JOIN department d ON s.departmentid = d.departmentid;
/*Retrieve all payments with patient names and payment methods.*/
SELECT pm.paymentid, p.firstname, p.lastname, pm.paymentmethod, pm.amount
FROM payment pm
JOIN patient p ON pm.patientid = p.patientid;
/*Find all doctors along with their department names.*/
SELECT d.doctorid, d.firstname, d.lastname, de.departmentname
FROM doctor d
JOIN department de ON d.departmentid = de.departmentid;
/*Find all diet recommendations with patient names and assigned by staff.*/
SELECT dr.recommendationid, p.firstname AS patient_name, dr.dietplan, dr.assignedby
FROM dietrecommendation dr
JOIN patient p ON dr.patientid = p.patientid;
/*Retrieve all genetic reports with patient names and test names.*/
SELECT gr.report_id, p.firstname, p.lastname, gr.test_name, gr.findings
FROM genetic_report gr
JOIN patient p ON gr.patient_id = p.patientid;
/*List all patients with their emergency contact details.*/
SELECT p.patientid, p.firstname, p.lastname, ec.contactname, ec.phonenumber
FROM patient p
JOIN emergencycontact ec ON p.emergencycontactid = ec.contactid;
/*Find all interns assigned to departments along with their supervisor names.*/
SELECT ia.assignmentid, i.firstname AS intern_name, d.departmentname, s.firstname AS supervisor_name
FROM internassignment ia
JOIN intern i ON ia.internid = i.internid
JOIN department d ON ia.departmentid = d.departmentid
JOIN staff s ON ia.supervisorid = s.staffid;

/*Retrieve all online appointments with patient names, doctor names, and payment status.*/
SELECT oa.onlineappointmentid, p.firstname AS patient_name, d.firstname AS doctor_name, pm.paymentstatus
FROM onlineappointment oa
JOIN patient p ON oa.patientid = p.patientid
JOIN doctor d ON oa.doctorid = d.doctorid
JOIN payment pm ON oa.paymentid = pm.paymentid;
/*Find all prescriptions with patient names, doctor names, and medication details.*/
SELECT pr.prescriptionid, p.firstname AS patient_name, d.firstname AS doctor_name, pr.medicationname, pr.dosageinstructions
FROM prescription pr
JOIN patient p ON pr.patientid = p.patientid
JOIN doctor d ON pr.doctorid = d.doctorid;
/* List all surgeries with patient names, doctor names, and surgery types.*/
SELECT s.surgeryid, p.firstname AS patient_name, d.firstname AS doctor_name, s.surgerytype
FROM surgery s
JOIN patient p ON s.patientid = p.patientid
JOIN doctor d ON s.doctorid = d.doctorid;
/*Retrieve all lab test results with patient names and test names.*/
SELECT lr.labresultid, p.firstname, p.lastname, lt.testname, lr.resultdetails
FROM labresult lr
JOIN patient p ON lr.patientid = p.patientid
JOIN labtest lt ON lr.labtestid = lt.labtestid;
/* Find all appointments with patient names and doctor names.*/
SELECT a.appointmentid, p.firstname AS patient_name, d.firstname AS doctor_name
FROM appointment a
JOIN patient p ON a.patientid = p.patientid
JOIN doctor d ON a.doctorid = d.doctorid;
/*List all patients along with their insurance provider details.*/
SELECT p.patientid, p.firstname, p.lastname, i.insuranceprovider
FROM patient p
JOIN insurance i ON p.insuranceid = i.insuranceid;
/* Find patients who have not made any payments.*/
SELECT p.patientid, p.firstname, p.lastname
FROM patient p
WHERE p.patientid NOT IN (SELECT patientid FROM payment);
/* List all doctors who have not conducted any surgeries.*/
SELECT d.doctorid, d.firstname, d.lastname
FROM doctor d
WHERE d.doctorid NOT IN (SELECT doctorid FROM surgery);
/*Retrieve patients who have more than one appointment.*/
SELECT p.patientid, p.firstname, p.lastname
FROM patient p
WHERE p.patientid IN (
    SELECT patientid
    FROM appointment
    GROUP BY patientid
    HAVING COUNT(appointmentid) > 1
);
/*List all equipment purchased from suppliers with more than 5 equipment items.*/
SELECT e.equipmentid, e.equipmentname
FROM equipment e
WHERE e.supplierid IN (
    SELECT supplierid
    FROM equipment
    GROUP BY supplierid
    HAVING COUNT(equipmentid) > 5
);

/*Retrieve patients who have undergone surgeries but have no lab results.*/
SELECT p.patientid, p.firstname, p.lastname
FROM patient p
WHERE p.patientid IN (SELECT patientid FROM surgery)
AND p.patientid NOT IN (SELECT patientid FROM labresult);

/*List all patients who have the same insurance provider as patient with ID 701.*/
SELECT p.patientid, p.firstname, p.lastname
FROM patient p
WHERE p.insuranceid = (
    SELECT insuranceid
    FROM patient
    WHERE patientid = 701
);
/* Retrieve the most expensive lab test.*/
SELECT lt.testname, lt.cost
FROM labtest lt
WHERE lt.cost = (
    SELECT MAX(cost)
    FROM labtest
);

/*Find patients who have appointments with doctors from the Cardiology department.*/
SELECT p.patientid, p.firstname, p.lastname
FROM patient p
WHERE p.patientid IN (
    SELECT a.patientid
    FROM appointment a
    JOIN doctor d ON a.doctorid = d.doctorid
    JOIN department de ON d.departmentid = de.departmentid
    WHERE de.departmentname = 'Cardiology'
);
/*List all patients who have not been assigned any diet recommendations.*/
SELECT p.patientid, p.firstname, p.lastname
FROM patient p
WHERE p.patientid NOT IN (SELECT patientid FROM dietrecommendation);
/* List all patients who have genetic reports with high-risk predictions*/
SELECT p.patientid, p.firstname, p.lastname
FROM patient p
WHERE p.patientid IN (
    SELECT gr.patient_id
    FROM genetic_report gr
    JOIN genetic_risk_prediction grp ON gr.report_id = grp.report_id
    WHERE grp.risk_level = 'High'
);

/*List all patients who have appointments with doctors specializing in Neurology.*/
SELECT p.patientid, p.firstname, p.lastname
FROM patient p
WHERE p.patientid IN (
    SELECT a.patientid
    FROM appointment a
    JOIN doctor d ON a.doctorid = d.doctorid
    WHERE d.specialization = 'Neurologist'
);

/*Find patients who have not made any payments.*/
SELECT p.patientid, p.firstname, p.lastname
FROM patient p
WHERE p.patientid NOT IN (SELECT patientid FROM payment);

/* List all equipment purchased from suppliers with more than 5 equipment items.*/
SELECT e.equipmentid, e.equipmentname
FROM equipment e
WHERE e.supplierid IN (
    SELECT supplierid
    FROM equipment
    GROUP BY supplierid
    HAVING COUNT(equipmentid) > 5
);

/*Find the department with the most doctors.*/

SELECT d.departmentname
FROM department d
WHERE d.departmentid = (
    SELECT TOP 1 departmentid
    FROM doctor
    GROUP BY departmentid
    ORDER BY COUNT(doctorid) DESC
);

/*Find patients who have appointments with doctors from the Cardiology department.*/

SELECT p.patientid, p.firstname, p.lastname
FROM patient p
WHERE p.patientid IN (
    SELECT a.patientid
    FROM appointment a
    JOIN doctor d ON a.doctorid = d.doctorid
    JOIN department de ON d.departmentid = de.departmentid
    WHERE de.departmentname = 'Cardiology'
);
/*List all patients who have not been assigned any diet recommendations.*/

SELECT p.patientid, p.firstname, p.lastname
FROM patient p
WHERE p.patientid NOT IN (SELECT patientid FROM dietrecommendation);

/*Find the doctor who has conducted the most surgeries.*/
SELECT d.doctorid, d.firstname, d.lastname
FROM doctor d
WHERE d.doctorid = (
    SELECT TOP 1 doctorid
    FROM surgery
    GROUP BY doctorid
    ORDER BY COUNT(surgeryid) DESC
);
/*List all patients who have appointments but no payments.*/

SELECT p.patientid, p.firstname, p.lastname
FROM patient p
WHERE p.patientid IN (SELECT patientid FROM appointment)
AND p.patientid NOT IN (SELECT patientid FROM payment);

/* Retrieve the patient with the most medical history entries*/
SELECT p.patientid, p.firstname, p.lastname
FROM patient p
WHERE p.patientid = (
    SELECT TOP 1 patientid
    FROM medicalhistory
    GROUP BY patientid
    ORDER BY COUNT(historyid) DESC
);












--Retrieve all lab tests that cost more than 1000.00:--

SELECT * FROM labtest WHERE cost > 1000.00;

--Count the total number of lab tests available:--
SELECT COUNT(*) AS total_tests FROM labtest;

--Retrieve lab tests that contain the word ‘Blood’ in the test name:--
SELECT * FROM labtest WHERE testname LIKE '%Blood%';

--Find all tests where the cost is between 500 and 1500:---

SELECT * FROM labtest WHERE cost BETWEEN 500 AND 1500;
--Retrieve all test names and their corresponding costs, sorted by cost in descending order:--

SELECT testname, cost FROM labtest ORDER BY cost DESC;

--Find the average cost of all lab tests:--

SELECT AVG(cost) AS average_cost FROM labtest;

--Retrieve all unique test names from the table:--

SELECT DISTINCT testname FROM labtest;

--Find tests whose description contains ‘cancer’ or ‘tumor’:--
SELECT * FROM labtest WHERE testdescription LIKE '%cancer%' OR testdescription LIKE '%tumor%';

--Find all tests that are more expensive than the average cost of all tests:--

SELECT * FROM labtest WHERE cost > (SELECT AVG(cost) FROM labtest);
 --Find the test name and cost of the most expensive test using a subquery:--
 SELECT testname, cost FROM labtest WHERE cost = (SELECT MAX(cost) FROM labtest);

 --Find tests that are more expensive than the ‘Complete Blood Count (CBC)’ test:--
   SELECT * FROM labtest WHERE cost > (SELECT cost FROM labtest WHERE testname = 'Complete Blood Count (CBC)');

   --Count how many tests cost less than the average test cost:--
   SELECT COUNT(*) FROM labtest WHERE cost < (SELECT AVG(cost) FROM labtest);

   --Retrieve the test with the highest cost whose cost is less than 2000:--

   SELECT * FROM labtest WHERE cost = (SELECT MAX(cost) FROM labtest WHERE cost < 2000);

   --Find tests that cost the same as the ‘HIV 1 & 2 Test’ using a subquery--
   SELECT * FROM labtest WHERE cost = (SELECT cost FROM labtest WHERE testname = 'HIV 1 & 2 Test');

   --Find the difference between the maximum and minimum test costs--
   SELECT (MAX(cost) - MIN(cost)) AS cost_difference FROM labtest;

  
  -- Retrieve all surgeries scheduled after April 1, 2025--

  SELECT * FROM surgery WHERE surgerydate > '2025-04-01';

  --Find the total number of scheduled surgeries--

  SELECT COUNT(*) AS total_surgeries FROM surgery;

  --List all unique types of surgeries performed--
  SELECT DISTINCT surgerytype FROM surgery;

  --Retrieve all surgeries performed by doctor with ID 610--
  SELECT * FROM surgery WHERE doctorid = 610;

  --Find all surgeries for patients with IDs between 710 and 720--
    SELECT * FROM surgery WHERE patientid BETWEEN 710 AND 720;

	--Retrieve all surgeries related to cancer treatment--
	SELECT * FROM surgery WHERE surgerydetails LIKE '%cancer%';

	--Find all surgeries that involve "removal" in the description--
	SELECT * FROM surgery WHERE surgerydetails LIKE '%removal%';

 --Get the number of surgeries performed by each doctor---
   SELECT doctorid, COUNT(*) AS surgery_count FROM surgery GROUP BY doctorid;

   --Find patients who have undergone more than one surgery--
   SELECT patientid FROM surgery GROUP BY patientid HAVING COUNT(*) > 1;

   --Retrieve the details of the most recent surgery performed--
   SELECT * FROM surgery WHERE surgerydate = (SELECT MAX(surgerydate) FROM surgery);

   --Find the patient who had the earliest scheduled surgery--
   SELECT patientid FROM surgery WHERE surgerydate = (SELECT MIN(surgerydate) FROM surgery);

   --Find surgeries that took place on the same date as a heart-related surgery--
   SELECT * FROM surgery WHERE surgerydate IN 
(SELECT surgerydate FROM surgery WHERE surgerytype LIKE '%Heart%');


--Find doctors who performed at least one kidney-related surgery--

SELECT DISTINCT doctorid FROM surgery WHERE surgerytype LIKE '%Kidney%';

--List all surgeries that cost the same as a liver transplant surgery (assuming cost is available in another table)--

SELECT * FROM surgery WHERE surgerytype IN 
(SELECT surgerytype FROM surgery WHERE surgerytype = 'Liver Transplant');


--Find a Specific Doctor--
SELECT * FROM staff WHERE firstname = 'Alice' AND lastname = 'Johnson';

--Count the Number of Staff Members--

SELECT COUNT(*) AS TotalStaff FROM staff;

--List All Unique Roles in the Hospital--

SELECT DISTINCT role FROM staff;

--Find Staff in a Specific Department--
SELECT * FROM staff WHERE departmentid = 202;

--Retrieve Doctors Working in a Specific Department--
SELECT * FROM staff WHERE role = 'Doctor' AND departmentid = 201;

--Find Contact Details of All Surgeons--

SELECT firstname, lastname, phonenumber, email FROM staff WHERE role LIKE '%Surgeon%';

-- Find Departments with More Than 3 Staff Members--

SELECT departmentid, COUNT(*) AS StaffCount
FROM staff
GROUP BY departmentid
HAVING COUNT(*) > 3;

-- Find the Role of a Specific Staff Member Using Subquery--
SELECT role FROM staff WHERE staffid = 
(SELECT staffid FROM staff WHERE email = 'charlie.brown@hospital.com');

--Retrieve Staff with ‘Doctor’ in Their Role--
SELECT * FROM staff WHERE role LIKE '%Doctor%';

--List All Staff Sorted by Department--

SELECT * FROM staff ORDER BY departmentid;

--Retrieve Staff Emails in Alphabetical Order--

SELECT email FROM staff ORDER BY email ASC;

--Get Staff Members Who Are Not Doctors--

SELECT * FROM staff WHERE role != 'Doctor';

--Find the Number of Anesthesiologists in the Hospital--

SELECT COUNT(*) AS AnesthesiologistCount FROM staff WHERE role = 'Anesthesiologist';

--Get Staff Members Whose Name Starts with 'A'--

SELECT * FROM staff WHERE firstname LIKE 'A%';

--Find the Department Name of a Specific Staff Member (Using Subquery)--
SELECT departmentname FROM department WHERE departmentid = 
(SELECT departmentid FROM staff WHERE firstname = 'Rachel' AND lastname = 'Scott');

--ind Staff Members Who Share the Same Last Name--

SELECT lastname, COUNT(*) AS Count FROM staff GROUP BY lastname HAVING COUNT(*) > 1;

--Average Staff Members per Department--
SELECT AVG(StaffCount) AS AverageStaffPerDepartment 
FROM (
    SELECT departmentid, COUNT(*) AS StaffCount 
    FROM staff 
    GROUP BY departmentid
) AS DepartmentCounts;

--Find the Average Staff Members in Departments with More Than 3 Staff Members--

SELECT AVG(StaffCount) AS AverageStaff 
FROM (
    SELECT departmentid, COUNT(*) AS StaffCount 
    FROM staff 
    GROUP BY departmentid 
    HAVING COUNT(*) > 3
) AS FilteredDepartments;


--Find Departments Where the Number of Staff is Above the Overall Average--

SELECT departmentid, COUNT(*) AS StaffCount 
FROM staff 
GROUP BY departmentid 
HAVING COUNT(*) > (SELECT AVG(StaffCount) FROM (SELECT COUNT(*) AS StaffCount FROM staff GROUP BY departmentid) AS AvgTable);

-- Count of Staff Members With Last Names Starting with 'M'--

SELECT COUNT(*) AS CountM FROM staff WHERE lastname LIKE 'M%';










Retrieve all unique universities

SELECT DISTINCT university FROM intern;

 Count the total number of interns
 SELECT COUNT(*) AS total_interns FROM intern;

 Retrieve all interns who are studying 'Computer Science'
 SELECT * FROM intern WHERE degreeprogram = 'Computer Science';


 Find all interns whose last name starts with 'M'
 SELECT * FROM intern WHERE lastname LIKE 'M%';


  Retrieve all interns who started their internship in June 2024

  SELECT * FROM intern WHERE startdate BETWEEN '2024-06-01' AND '2024-06-30';

  Find the latest end date of all internships
  SELECT MAX(enddate) AS latest_end_date FROM intern;

  List all interns in alphabetical order by their first name
  SELECT * FROM intern ORDER BY firstname ASC;

   Find all interns whose email contains 'university'
   SELECT * FROM intern WHERE email LIKE '%university%';

   Count the number of interns per university
   SELECT university, COUNT(*) AS total_interns FROM intern GROUP BY university ORDER BY total_interns DESC;

   Find the degree programs with more than 2 interns

   SELECT degreeprogram, COUNT(*) AS total_interns 
FROM intern 
GROUP BY degreeprogram 
HAVING COUNT(*) > 2;

Find the universities that have interns whose internships end after Dec 2024
SELECT DISTINCT university 
FROM intern 
WHERE enddate > '2024-12-31';

Find interns who have the same university as 'Alice Johnson'
SELECT * 
FROM intern 
WHERE university = (SELECT university FROM intern WHERE firstname = 'Alice' AND lastname = 'Johnson');

Find interns who have the same degree program as 'Bob Smith'

SELECT * 
FROM intern 
WHERE degreeprogram = (SELECT degreeprogram FROM intern WHERE firstname = 'Bob' AND lastname = 'Smith');


Find interns who started before 'Charlie Brown'
SELECT * 
FROM intern 
WHERE startdate < (SELECT startdate FROM intern WHERE firstname = 'Charlie' AND lastname = 'Brown');

Find interns from universities that have more than 2 interns

SELECT * 
FROM intern 
WHERE university IN (SELECT university FROM intern GROUP BY university HAVING COUNT(*) > 2);

Find the interns whose phone number starts with the same digits as 'Emma Davis'
SELECT * 
FROM intern 
WHERE phonenumber LIKE (SELECT CONCAT(SUBSTRING(phonenumber, 1, 3), '%') FROM intern WHERE firstname = 'Emma' AND lastname = 'Davis');

Find interns whose start date is the same as 'Nathan White'
SELECT * 
FROM intern 
WHERE startdate = (SELECT startdate FROM intern WHERE firstname = 'Nathan' AND lastname = 'White');


Find interns who have the same end date as the intern with the earliest end date
SELECT * 
FROM intern 
WHERE enddate = (SELECT MIN(enddate) FROM intern);


















 Count the total number of appointments
 SELECT COUNT(*) AS total_appointments FROM onlineappointment;


 List all scheduled appointments
 SELECT * FROM onlineappointment WHERE status = 'scheduled';

 Find all completed appointments
 SELECT * FROM onlineappointment WHERE status = 'completed';

 Retrieve all canceled appointments
 SELECT * FROM onlineappointment WHERE status = 'canceled';


  Find all appointments scheduled for a specific date (e.g., '2025-03-10')
  SELECT * FROM onlineappointment WHERE appointmentdate = '2025-03-10';

  Count the number of completed appointments
  SELECT COUNT(*) AS completed_appointments FROM onlineappointment WHERE status = 'completed';

  Find appointments scheduled in April 2025
  SELECT * FROM onlineappointment 
WHERE appointmentdate BETWEEN '2025-04-01' AND '2025-04-30';

Find doctors who have more than 2 scheduled appointments
SELECT doctorid 
FROM onlineappointment 
WHERE status = 'scheduled' 
GROUP BY doctorid 
HAVING COUNT(*) > 2;

Find patients who have completed at least one appointment
SELECT DISTINCT patientid 
FROM onlineappointment 
WHERE status = 'completed';

 Get appointments for the same doctor as appointment ID 5
 SELECT * FROM onlineappointment 
WHERE doctorid = (SELECT doctorid FROM onlineappointment WHERE onlineappointmentid = 5);

Find all appointments for the same patient as appointment ID 10
SELECT * FROM onlineappointment 
WHERE patientid = (SELECT patientid FROM onlineappointment WHERE onlineappointmentid = 10);

 Get appointments for doctors who have completed appointments
 SELECT * FROM onlineappointment 
WHERE doctorid IN (SELECT DISTINCT doctorid FROM onlineappointment WHERE status = 'completed');

Retrieve all appointments that were canceled for patients who also have scheduled appointments
SELECT * FROM onlineappointment 
WHERE status = 'canceled' 
AND patientid IN (SELECT DISTINCT patientid FROM onlineappointment WHERE status = 'scheduled');

Find doctors with no completed appointments
SELECT doctorid 
FROM onlineappointment 
WHERE doctorid NOT IN (SELECT DISTINCT doctorid FROM onlineappointment WHERE status = 'completed');

 Retrieve appointments where the payment was completed
 SELECT * FROM onlineappointment 
WHERE paymentid IN (SELECT DISTINCT paymentid FROM onlineappointment WHERE paymentid IS NOT NULL);



Count the number of patients with a recorded medical history
SELECT COUNT(*) AS total_patients FROM medicalhistory;


Find the number of patients who have diabetes
SELECT COUNT(*) AS diabetes_patients FROM medicalhistory WHERE diagnosis LIKE '%Diabetes%';

Get all patients who have received antibiotic treatment
SELECT * FROM medicalhistory WHERE treatmenthistory LIKE '%antibiotic%';

Retrieve all patients diagnosed with heart-related conditions
SELECT * FROM medicalhistory WHERE diagnosis LIKE '%Heart%' OR diagnosis LIKE '%Cardiac%';


	Retrieve medical history for patients who also have an appointment scheduled
	SELECT * FROM medicalhistory 
WHERE patientid IN (SELECT patientid FROM onlineappointment WHERE status = 'scheduled');


Retrieve patients who are allergic to 'Peanuts'
SELECT * FROM medicalhistory WHERE allergydetails LIKE '%Peanuts%';

Get all appointments for a specific doctor (e.g., doctorid = 601)

SELECT * FROM onlineappointment WHERE doctorid = 601;


Retrieve all appointments with a NULL payment ID (not paid yet)
SELECT * FROM onlineappointment WHERE paymentid IS NULL;

Find patients who have appointments but have never made a payment
SELECT patientid FROM onlineappointment WHERE patientid NOT IN 
(SELECT DISTINCT patientid FROM onlineappointment WHERE paymentid IS NOT NULL);
