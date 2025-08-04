-- Solución: Base de Datos para "DiplomaHub" - Academia de Diplomados Online
-- Contexto de la Empresa: Academia de diplomados onlines
-- Nombre: DiplomaHub

-- Descripción: DiplomaHub es una plataforma de educación en línea que ofrece programas de diplomado en áreas profesionales como tecnología, negocios y diseño. Los estudiantes pueden inscribirse en diplomados estructurados en cursos modulares, asistir a sesiones en vivo, realizar evaluaciones y obtener certificaciones. La base de datos organizará toda la operación académica, administrativa y financiera, mejorando la experiencia del estudiante y optimizando la gestión interna.

-- Beneficios de la base de datos:

-- Centraliza la información de usuarios, cursos y diplomas.

-- Permite seguimiento del progreso académico.

-- Automatiza procesos de inscripción y pagos.

-- Reduce tiempos de respuesta de <10 segundos a <200 ms.

-- Elimina pérdida de datos y errores de consistencia.

-- Eliminar tablas existentes (precaución)

DROP TABLE IF EXISTS payments;
DROP TABLE IF EXISTS schedules;
DROP TABLE IF EXISTS enrollments;
DROP TABLE IF EXISTS courses;
DROP TABLE IF EXISTS diplomas;
DROP TABLE IF EXISTS users;

-- Tabla de usuarios
CREATE TABLE users (
    user_id SERIAL PRIMARY KEY,
    email VARCHAR(255) UNIQUE NOT NULL,
    password VARCHAR(255) NOT NULL,
    full_name VARCHAR(100) NOT NULL,
    role VARCHAR(20) CHECK (role IN ('student', 'instructor', 'admin'))
);

-- Tabla de diplomas
CREATE TABLE diplomas (
    diploma_id SERIAL PRIMARY KEY,
    title VARCHAR(150) NOT NULL,
    description TEXT,
    total_hours INT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Tabla de cursos
CREATE TABLE courses (
    course_id SERIAL PRIMARY KEY,
    diploma_id INT REFERENCES diplomas(diploma_id) ON DELETE CASCADE,
    name VARCHAR(100) NOT NULL,
    credits SMALLINT NOT NULL
);

-- Tabla de inscripciones
CREATE TABLE enrollments (
    enrollment_id SERIAL PRIMARY KEY,
    user_id INT REFERENCES users(user_id) ON DELETE CASCADE,
    diploma_id INT REFERENCES diplomas(diploma_id) ON DELETE CASCADE,
    enrollment_date DATE NOT NULL,
    status VARCHAR(20) CHECK (status IN ('active', 'completed', 'cancelled'))
);

-- Tabla de horarios
CREATE TABLE schedules (
    schedule_id SERIAL PRIMARY KEY,
    course_id INT REFERENCES courses(course_id) ON DELETE CASCADE,
    day_of_week VARCHAR(10) NOT NULL,
    start_time TIME NOT NULL,
    end_time TIME NOT NULL
);

-- Tabla de pagos
CREATE TABLE payments (
    payment_id SERIAL PRIMARY KEY,
    user_id INT REFERENCES users(user_id) ON DELETE CASCADE,
    amount DECIMAL(10,2) NOT NULL,
    payment_date DATE NOT NULL,
    transaction_code VARCHAR(50) UNIQUE
);