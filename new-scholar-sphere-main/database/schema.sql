-- ==========================================
-- 1. INFRASTRUCTURE & LOOKUP TABLES
-- ==========================================

CREATE TABLE IF NOT EXISTS campuses (
    campus_id SERIAL PRIMARY KEY,
    campus_name VARCHAR(100) UNIQUE NOT NULL,
    created_at TIMESTAMPTZ DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS colleges (
    college_id SERIAL PRIMARY KEY,
    campus_id INTEGER NOT NULL REFERENCES campuses(campus_id) ON DELETE CASCADE,
    college_name VARCHAR(255) NOT NULL,
    is_graduate BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMPTZ DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS departments (
    department_id SERIAL PRIMARY KEY,
    college_id INTEGER NOT NULL REFERENCES colleges(college_id) ON DELETE CASCADE,
    department_name VARCHAR(255) NOT NULL,
    created_at TIMESTAMPTZ DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS school_years (
    school_year_id SERIAL PRIMARY KEY,
    year_label VARCHAR(20) UNIQUE NOT NULL
);

CREATE TABLE IF NOT EXISTS school_semesters (
    school_semester_id SERIAL PRIMARY KEY,
    semester_label VARCHAR(50) UNIQUE NOT NULL
);

CREATE TABLE IF NOT EXISTS research_output_types (
    output_type_id SERIAL PRIMARY KEY,
    output_type_name VARCHAR(100) UNIQUE NOT NULL
);

CREATE TABLE IF NOT EXISTS research_types (
    research_type_id SERIAL PRIMARY KEY,
    research_type_name VARCHAR(100) UNIQUE NOT NULL
);

-- ==========================================
-- 2. USERS & AUTHENTICATION
-- ==========================================

CREATE TABLE IF NOT EXISTS users (
    user_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    middle_initial VARCHAR(5),
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    password_hash TEXT NOT NULL,
    campus_id INTEGER REFERENCES campuses(campus_id),
    college_id INTEGER REFERENCES colleges(college_id),
    department_id INTEGER REFERENCES departments(department_id),
    created_at TIMESTAMPTZ DEFAULT CURRENT_TIMESTAMP
);

-- ==========================================
-- 3. WORKFLOW 1: RESEARCH EVALUATIONS
-- ==========================================

CREATE TABLE IF NOT EXISTS research_evaluations (
    evaluation_id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES users(user_id) ON DELETE CASCADE,
    research_title TEXT NOT NULL,
    authors TEXT NOT NULL,
    school_year_id INTEGER REFERENCES school_years(school_year_id),
    semester VARCHAR(20) NOT NULL,
    appointment_date DATE NOT NULL,
    appointment_time TIME NOT NULL,
    status VARCHAR(50) DEFAULT 'Submitted',
    remarks TEXT,
    is_authorship_verified BOOLEAN DEFAULT FALSE,
    is_evaluation_form_verified BOOLEAN DEFAULT FALSE,
    is_full_paper_verified BOOLEAN DEFAULT FALSE,
    is_turnitin_verified BOOLEAN DEFAULT FALSE,
    is_grammarly_verified BOOLEAN DEFAULT FALSE,
    is_journal_info_verified BOOLEAN DEFAULT FALSE,
    created_at TIMESTAMPTZ DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMPTZ DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS evaluation_files (
    file_id SERIAL PRIMARY KEY,
    evaluation_id INTEGER REFERENCES research_evaluations(evaluation_id) ON DELETE CASCADE,
    file_category VARCHAR(50) NOT NULL,
    file_path TEXT NOT NULL,
    file_name TEXT NOT NULL,
    uploaded_at TIMESTAMPTZ DEFAULT CURRENT_TIMESTAMP
);

-- ==========================================
-- 4. WORKFLOW 2: RESEARCH RECORDS
-- ==========================================

CREATE TABLE IF NOT EXISTS research_records (
    record_id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES users(user_id),
    school_year_id INTEGER REFERENCES school_years(school_year_id),
    semester VARCHAR(20) NOT NULL,
    research_title TEXT NOT NULL,
    authors TEXT NOT NULL,
    output_type_id INTEGER REFERENCES research_output_types(output_type_id),
    research_type_id INTEGER REFERENCES research_types(research_type_id),
    funding_source TEXT,
    remarks TEXT,
    file_path TEXT NOT NULL,
    created_at TIMESTAMPTZ DEFAULT CURRENT_TIMESTAMP
);
