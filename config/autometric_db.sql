-- ============================================================
--  Autometric DB — Quick Monkee Oil Changers
--  ERD-based schema: all tables with FK relationships
-- ============================================================

CREATE DATABASE IF NOT EXISTS qmsystem
  CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

USE qmsystem;

-- ------------------------------------------------------------
-- 1. ROLES  (lookup table — owner, manager, receptionist, etc.)
-- ------------------------------------------------------------
CREATE TABLE roles (
  id         TINYINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  name       VARCHAR(50) NOT NULL UNIQUE  -- owner | manager | receptionist | mechanic | partsman | supplier
);

INSERT INTO roles (name) VALUES
  ('owner'),
  ('manager'),
  ('receptionist'),
  ('mechanic'),
  ('partsman'),
  ('supplier');

-- ------------------------------------------------------------
-- 2. USERS  (all system accounts, each linked to one role)
-- ------------------------------------------------------------
CREATE TABLE users (
  id           INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  role_id      TINYINT UNSIGNED NOT NULL,
  name         VARCHAR(100)     NOT NULL,
  email        VARCHAR(150)     NOT NULL UNIQUE,
  password     VARCHAR(255)     NOT NULL,          -- bcrypt
  is_active    TINYINT(1)       NOT NULL DEFAULT 1,
  created_at   TIMESTAMP        NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at   TIMESTAMP        NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  CONSTRAINT fk_users_role FOREIGN KEY (role_id) REFERENCES roles (id)
);

-- ------------------------------------------------------------
-- 3. CUSTOMERS  (vehicle owner / walk-in clients)
-- ------------------------------------------------------------
CREATE TABLE customers (
  id           INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  name         VARCHAR(100) NOT NULL,
  phone        VARCHAR(20),
  email        VARCHAR(150),
  address      TEXT,
  created_at   TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- ------------------------------------------------------------
-- 4. VEHICLES  (one customer can have many vehicles)
-- ------------------------------------------------------------
CREATE TABLE vehicles (
  id             INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  customer_id    INT UNSIGNED NOT NULL,
  plate_number   VARCHAR(20)  NOT NULL,
  make           VARCHAR(60),
  model          VARCHAR(60),
  year           YEAR,
  color          VARCHAR(40),
  CONSTRAINT fk_vehicles_customer FOREIGN KEY (customer_id) REFERENCES customers (id)
);

-- ------------------------------------------------------------
-- 5. APPOINTMENTS
-- ------------------------------------------------------------
CREATE TABLE appointments (
  id             INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  customer_id    INT UNSIGNED NOT NULL,
  vehicle_id     INT UNSIGNED NOT NULL,
  scheduled_at   DATETIME     NOT NULL,
  notes          TEXT,
  status         ENUM('scheduled','done','cancelled') NOT NULL DEFAULT 'scheduled',
  created_by     INT UNSIGNED NOT NULL,              -- receptionist user id
  created_at     TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  CONSTRAINT fk_appt_customer FOREIGN KEY (customer_id) REFERENCES customers (id),
  CONSTRAINT fk_appt_vehicle  FOREIGN KEY (vehicle_id)  REFERENCES vehicles (id),
  CONSTRAINT fk_appt_creator  FOREIGN KEY (created_by)  REFERENCES users (id)
);

-- ------------------------------------------------------------
-- 6. JOB ORDERS
-- ------------------------------------------------------------
CREATE TABLE job_orders (
  id              INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  jo_number       VARCHAR(20)  NOT NULL UNIQUE,     -- e.g. JO-00001
  customer_id     INT UNSIGNED NOT NULL,
  vehicle_id      INT UNSIGNED NOT NULL,
  appointment_id  INT UNSIGNED,                     -- nullable (walk-in has no appt)
  service_desc    TEXT         NOT NULL,
  status          ENUM('pending','in_progress','for_review','approved','cancelled')
                  NOT NULL DEFAULT 'pending',
  mechanic_id     INT UNSIGNED,                     -- assigned mechanic
  created_by      INT UNSIGNED NOT NULL,            -- receptionist
  approved_by     INT UNSIGNED,                     -- manager
  overdue_flag    TINYINT(1)   NOT NULL DEFAULT 0,
  created_at      TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at      TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  CONSTRAINT fk_jo_customer    FOREIGN KEY (customer_id)    REFERENCES customers (id),
  CONSTRAINT fk_jo_vehicle     FOREIGN KEY (vehicle_id)     REFERENCES vehicles (id),
  CONSTRAINT fk_jo_appt        FOREIGN KEY (appointment_id) REFERENCES appointments (id),
  CONSTRAINT fk_jo_mechanic    FOREIGN KEY (mechanic_id)    REFERENCES users (id),
  CONSTRAINT fk_jo_creator     FOREIGN KEY (created_by)     REFERENCES users (id),
  CONSTRAINT fk_jo_approver    FOREIGN KEY (approved_by)    REFERENCES users (id)
);

-- ------------------------------------------------------------
-- 7. JO STATUS HISTORY  (audit trail per job order)
-- ------------------------------------------------------------
CREATE TABLE jo_status_history (
  id          INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  jo_id       INT UNSIGNED NOT NULL,
  changed_by  INT UNSIGNED NOT NULL,
  old_status  VARCHAR(20),
  new_status  VARCHAR(20)  NOT NULL,
  notes       TEXT,
  changed_at  TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  CONSTRAINT fk_joh_jo   FOREIGN KEY (jo_id)      REFERENCES job_orders (id),
  CONSTRAINT fk_joh_user FOREIGN KEY (changed_by) REFERENCES users (id)
);

-- ------------------------------------------------------------
-- 8. PARTS (inventory)
-- ------------------------------------------------------------
CREATE TABLE parts (
  id            INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  sku           VARCHAR(50)    NOT NULL UNIQUE,
  name          VARCHAR(100)   NOT NULL,
  description   TEXT,
  unit_price    DECIMAL(10,2)  NOT NULL DEFAULT 0.00,
  quantity      INT UNSIGNED   NOT NULL DEFAULT 0,
  min_threshold INT UNSIGNED   NOT NULL DEFAULT 5,  -- low-stock alert level
  created_at    TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at    TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

-- ------------------------------------------------------------
-- 9. JOB ORDER PARTS  (parts issued to a job order)
-- ------------------------------------------------------------
CREATE TABLE job_order_parts (
  id          INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  jo_id       INT UNSIGNED   NOT NULL,
  part_id     INT UNSIGNED   NOT NULL,
  quantity    INT UNSIGNED   NOT NULL DEFAULT 1,
  unit_price  DECIMAL(10,2)  NOT NULL,              -- price at time of issue
  issued_by   INT UNSIGNED   NOT NULL,              -- partsman user id
  issued_at   TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  CONSTRAINT fk_jop_jo      FOREIGN KEY (jo_id)    REFERENCES job_orders (id),
  CONSTRAINT fk_jop_part    FOREIGN KEY (part_id)  REFERENCES parts (id),
  CONSTRAINT fk_jop_issuer  FOREIGN KEY (issued_by) REFERENCES users (id)
);

-- ------------------------------------------------------------
-- 10. SUPPLIERS  (external vendor profile linked to a user)
-- ------------------------------------------------------------
CREATE TABLE suppliers (
  id           INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  user_id      INT UNSIGNED NOT NULL UNIQUE,        -- supplier's login account
  company_name VARCHAR(150) NOT NULL,
  contact_name VARCHAR(100),
  phone        VARCHAR(20),
  email        VARCHAR(150),
  address      TEXT,
  CONSTRAINT fk_supplier_user FOREIGN KEY (user_id) REFERENCES users (id)
);

-- ------------------------------------------------------------
-- 11. PURCHASE ORDERS
-- ------------------------------------------------------------
CREATE TABLE purchase_orders (
  id                INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  po_number         VARCHAR(20)   NOT NULL UNIQUE,  -- e.g. PO-00001
  supplier_id       INT UNSIGNED  NOT NULL,
  part_id           INT UNSIGNED  NOT NULL,
  quantity          INT UNSIGNED  NOT NULL,
  unit_price        DECIMAL(10,2) NOT NULL DEFAULT 0.00,
  status            ENUM('pending','confirmed','declined','fulfilled')
                    NOT NULL DEFAULT 'pending',
  expected_delivery DATE,
  created_by        INT UNSIGNED  NOT NULL,         -- partsman user id
  created_at        TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  updated_at        TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  CONSTRAINT fk_po_supplier FOREIGN KEY (supplier_id) REFERENCES suppliers (id),
  CONSTRAINT fk_po_part     FOREIGN KEY (part_id)     REFERENCES parts (id),
  CONSTRAINT fk_po_creator  FOREIGN KEY (created_by)  REFERENCES users (id)
);

-- ------------------------------------------------------------
-- 12. AUDIT LOGS  (owner-visible action trail)
-- ------------------------------------------------------------
CREATE TABLE audit_logs (
  id          INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
  user_id     INT UNSIGNED  NOT NULL,
  action      VARCHAR(255)  NOT NULL,
  target      VARCHAR(100),                         -- table / entity name
  target_id   INT UNSIGNED,                         -- row id affected
  created_at  TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  CONSTRAINT fk_audit_user FOREIGN KEY (user_id) REFERENCES users (id)
);

-- ------------------------------------------------------------
-- DEFAULT OWNER ACCOUNT  (password: Admin@1234 — change after first login)
-- ------------------------------------------------------------
INSERT INTO users (role_id, name, email, password) VALUES (
  1,
  'System Owner',
  'owner@quickmonkee.com',
  '$2y$12$YourBcryptHashHere'   -- replace with: password_hash('Admin@1234', PASSWORD_BCRYPT)
);
