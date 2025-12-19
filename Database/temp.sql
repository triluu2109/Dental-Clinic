-- CREATE DATABASE dental_clinic;
-- GO
--     USE dental_clinic;
-- GO
CREATE TABLE work_schedules (
    id INT NOT NULL IDENTITY(1, 1),
    DAY DATE NOT NULL,
    shift INT NOT NULL,
    PRIMARY KEY (id)
);

CREATE TABLE salaries (
    id INT NOT NULL IDENTITY(1, 1),
    basic_salary FLOAT NOT NULL,
    bonus FLOAT NOT NULL,
    fine FLOAT NOT NULL,
    allowance FLOAT NOT NULL,
    PRIMARY KEY (id)
);

CREATE TABLE users (
    id INT NOT NULL IDENTITY(1, 1),
    full_name VARCHAR(50) NOT NULL,
    citizen_id VARCHAR(12) NOT NULL,
    phone_number VARCHAR(10) NOT NULL,
    address VARCHAR(50) NOT NULL,
    gender BIT NOT NULL,
    dob DATE NOT NULL,
    role VARCHAR(10) NOT NULL,
    username VARCHAR(50) NOT NULL,
    PASSWORD VARCHAR(255) NOT NULL,
    email VARCHAR(50) NOT NULL,
    salary_coefficient FLOAT NOT NULL,
    work_schedule_id INT NOT NULL,
    salary_id INT NOT NULL,
    PRIMARY KEY (id),
    FOREIGN KEY (work_schedule_id) REFERENCES work_schedules(id),
    FOREIGN KEY (salary_id) REFERENCES salaries(id)
);

CREATE TABLE receptionists (
    user_id INT NOT NULL,
    PRIMARY KEY (user_id),
    FOREIGN KEY (user_id) REFERENCES users(id)
);

CREATE TABLE administrators (
    user_id INT NOT NULL,
    PRIMARY KEY (user_id),
    FOREIGN KEY (user_id) REFERENCES users(id)
);

CREATE TABLE doctors (
    user_id INT NOT NULL,
    specialization_id INT,
    PRIMARY KEY (user_id),
    FOREIGN KEY (user_id) REFERENCES users(id),
    FOREIGN KEY (specialization_id) REFERENCES doctor_specializations(specialization_id)
);

CREATE TABLE doctor_specializations (
    specialization_id INT IDENTITY(1, 1) PRIMARY KEY,
    specialization_name VARCHAR(100) NOT NULL UNIQUE
);

CREATE TABLE patients (
    id INT NOT NULL IDENTITY(1, 1),
    full_name VARCHAR(50) NOT NULL,
    gender BIT NOT NULL,
    age INT NOT NULL,
    phone_number VARCHAR(10) NOT NULL,
    address VARCHAR(50) NOT NULL,
    PRIMARY KEY (id)
);

CREATE TABLE receptions (
    user_id INT NOT NULL,
    patient_id INT NOT NULL,
    PRIMARY KEY (user_id, patient_id),
    FOREIGN KEY (user_id) REFERENCES receptionists(user_id),
    FOREIGN KEY (patient_id) REFERENCES patients(id)
);

CREATE TABLE appointments (
    id INT NOT NULL IDENTITY(1, 1),
    notes VARCHAR(50) NOT NULL,
    STATUS BIT NOT NULL,
    appointment_date DATE NOT NULL,
    user_id INT NOT NULL,
    patient_id INT NOT NULL,
    PRIMARY KEY (id),
    FOREIGN KEY (user_id) REFERENCES doctors(user_id),
    FOREIGN KEY (patient_id) REFERENCES patients(id)
);

CREATE TABLE medical_records (
    id INT NOT NULL IDENTITY(1, 1),
    diagnosis VARCHAR(50) NOT NULL,
    treatment VARCHAR(50) NOT NULL,
    symptoms VARCHAR(50) NOT NULL,
    patient_id INT NOT NULL,
    PRIMARY KEY (id),
    FOREIGN KEY (patient_id) REFERENCES patients(id) ON DELETE CASCADE
);

CREATE TABLE prescriptions (
    id INT NOT NULL IDENTITY(1, 1),
    DAY DATE NOT NULL,
    patient_id INT NOT NULL,
    user_id INT NOT NULL,
    PRIMARY KEY (id),
    FOREIGN KEY (patient_id) REFERENCES patients(id),
    FOREIGN KEY (user_id) REFERENCES doctors(user_id)
);

CREATE TABLE prescription_details (
    id INT NOT NULL IDENTITY(1, 1),
    medication_name VARCHAR(50) NOT NULL,
    quantity INT NOT NULL,
    duration INT NOT NULL,
    dosage INT NOT NULL,
    frequency INT NOT NULL,
    notes VARCHAR(50) NOT NULL,
    prescription_id INT NOT NULL,
    PRIMARY KEY (id),
    FOREIGN KEY (prescription_id) REFERENCES prescriptions(id)
);

CREATE TABLE service_categories (
    id INT PRIMARY KEY IDENTITY(1, 1),
    name NVARCHAR(255) NOT NULL UNIQUE -- Name of the category
);

CREATE TABLE services (
    id INT PRIMARY KEY IDENTITY(1, 1),
    category_id INT NOT NULL,
    name NVARCHAR(255) NOT NULL,
    price DECIMAL(18, 2) NOT NULL,
    FOREIGN KEY (category_id) REFERENCES service_categories(id) -- Foreign key constraint
);

CREATE TABLE treatments (
    id INT PRIMARY KEY IDENTITY(1, 1),
    substitute_doctor_name NVARCHAR(50) NOT NULL,
    doctor_id INT NOT NULL,
    patient_id INT NOT NULL,
    treatment_date DATE NOT NULL,
    notes NVARCHAR(255),
    FOREIGN KEY (doctor_id) REFERENCES doctors(user_id) ON DELETE CASCADE,
    FOREIGN KEY (patient_id) REFERENCES patients(id) ON DELETE CASCADE
);

CREATE TABLE fixed_materials (
    id INT PRIMARY KEY IDENTITY(1, 1),
    name NVARCHAR(255) NOT NULL,
    color NVARCHAR(50),
    size NVARCHAR(50),
    unit NVARCHAR(50),
    value DECIMAL(18, 2) NOT NULL,
    quantity INT NOT NULL,
    expiration_date DATE NOT NULL,
    TYPE NVARCHAR(50) NOT NULL -- Type of material
);

CREATE TABLE consumable_materials (
    id INT PRIMARY KEY IDENTITY(1, 1),
    name NVARCHAR(255) NOT NULL,
    color NVARCHAR(50),
    size NVARCHAR(50),
    unit NVARCHAR(50),
    value DECIMAL(18, 2) NOT NULL,
    quantity INT NOT NULL,
    expiration_date DATE NOT NULL,
    TYPE NVARCHAR(50) NOT NULL -- Type of consumable
);

CREATE TABLE invoices (
    id INT NOT NULL IDENTITY(1, 1),
    payment_method BIT NOT NULL,
    total_price FLOAT NOT NULL,
    prescription_id INT NOT NULL,
    patient_id INT NOT NULL,
    PRIMARY KEY (id),
    FOREIGN KEY (prescription_id) REFERENCES prescriptions(id),
    FOREIGN KEY (patient_id) REFERENCES patients(id)
);

CREATE TABLE invoice_details (
    id INT PRIMARY KEY IDENTITY(1, 1),
    invoice_id INT NOT NULL,
    service_id INT NOT NULL,
    consumable_id INT,
    fixed_material_id INT,
    quantity INT NOT NULL,
    unit_price DECIMAL(18, 2) NOT NULL,
    total_price DECIMAL(18, 2) NOT NULL,
    FOREIGN KEY (invoice_id) REFERENCES invoices(id) ON DELETE CASCADE,
    FOREIGN KEY (service_id) REFERENCES services(id) ON DELETE CASCADE,
    FOREIGN KEY (consumable_id) REFERENCES consumable_materials(id) ON DELETE CASCADE,
    FOREIGN KEY (fixed_material_id) REFERENCES fixed_materials(id) ON DELETE CASCADE
);