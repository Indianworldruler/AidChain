CREATE TABLE users (

    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(150) UNIQUE NOT NULL,
    password VARCHAR(255) NOT NULL,
    role ENUM('Admin','Manager','Staff') NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP

);

CREATE TABLE aid_requests (

    id INT PRIMARY KEY AUTO_INCREMENT,
    title VARCHAR(255) NOT NULL,
    description TEXT,
    priority ENUM('Low','Medium','High'),
    status ENUM('Pending','Approved','Rejected','Completed'),
    location VARCHAR(255),
    beneficiaries INT,
    created_by INT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP

);

CREATE TABLE assignments (

    id INT PRIMARY KEY AUTO_INCREMENT,
    request_id INT,
    assigned_to INT,
    assigned_by INT,
    status VARCHAR(50),
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP

);

CREATE TABLE approvals (

    id INT PRIMARY KEY AUTO_INCREMENT,
    request_id INT,
    decision VARCHAR(50),
    approved_by INT,
    approved_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP

);

CREATE TABLE notifications (

    id INT PRIMARY KEY AUTO_INCREMENT,
    message TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP

);

CREATE TABLE audit_logs (

    id INT PRIMARY KEY AUTO_INCREMENT,
    action TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP

);