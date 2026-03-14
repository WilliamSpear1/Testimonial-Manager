CREATE TABLE Employee (
    id UUID PRIMARY KEY,
    firstName VARCHAR(200),
    lastName VARCHAR(200),
    email VARCHAR(255) UNIQUE,
    phoneNumber VARCHAR(20),
    profilePic BLOB
);

CREATE TABLE Review (
    id UUID PRIMARY KEY,
    employee_id UUID NOT NULL,
    CONSTRAINT fk_review_employee
        FOREIGN KEY (employee_id) REFERENCES Employee (id)
        ON DELETE CASCADE
        ON UPDATE RESTRICT
);
CREATE INDEX idx_review_employee_id ON Review(employee_id);

CREATE TABLE Service  (
    id UUID,
    employee_id UUID NOT NULl,
    service VARCHAR(200),
    CONSTRAINT fk_service_employee
        FOREIGN KEY (employee_id) REFERENCES Employee (id)
        ON DELETE CASCADE
        ON UPDATE RESTRICT
);
CREATE INDEX idx_service_employee_id ON Service(employee_id);