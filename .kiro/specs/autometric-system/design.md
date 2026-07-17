# Design Document — Autometric System

## Overview

The Autometric System is a PHP/MySQL web application hosted on XAMPP. It uses a role-based folder structure where each role (owner, manager, admins, mechanic, partsman, supplier) has its own directory containing its views, controllers, and logic. A shared core handles authentication, session management, database access, and common utilities.

---

## Architecture

The system follows a simple MVC-inspired structure without a heavy framework — plain PHP with PDO for database access, HTML/CSS/JS for the frontend, and Bootstrap for responsive UI.

```
/autometric/               ← project root (htdocs/Quick Monkee Autometric System)
│
├── index.php              ← login page (entry point)
├── logout.php
├── config/
│   └── db.php             ← PDO database connection
│
├── core/
│   ├── auth.php           ← session check, role guard helpers
│   └── functions.php      ← shared utility functions
│
├── assets/
│   ├── css/
│   ├── js/
│   └── img/
│
├── admins/                ← Receptionist portal
├── manager/               ← Manager portal
├── owner/                 ← Owner portal
├── mechanic/              ← Mechanic portal
├── partsman/              ← Partsman portal
└── supplier/              ← Supplier portal
```

Each role folder contains:
```
{role}/
├── dashboard.php          ← main landing page after login
├── {feature}.php          ← feature pages specific to the role
└── includes/
    └── header.php         ← role-specific nav/header
```

---

## Components and Interfaces

### Authentication Flow

1. User submits credentials on `index.php`
2. `core/auth.php` validates against the `users` table
3. On success, session variables `$_SESSION['user_id']`, `$_SESSION['role']`, `$_SESSION['name']` are set
4. User is redirected to `/{role}/dashboard.php`
5. Every role page starts with a `require_once '../core/auth.php'` guard that checks session and role match

### Role Guards

```php
// core/auth.php
function require_role($expected_role) {
    if (!isset($_SESSION['role']) || $_SESSION['role'] !== $expected_role) {
        header('Location: ../index.php?error=unauthorized');
        exit();
    }
}
```

### Role → Folder Mapping

| Role        | Folder      | Dashboard             |
|-------------|-------------|------------------------|
| owner       | /owner      | owner/dashboard.php    |
| manager     | /manager    | manager/dashboard.php  |
| receptionist| /admins     | admins/dashboard.php   |
| mechanic    | /mechanic   | mechanic/dashboard.php |
| partsman    | /partsman   | partsman/dashboard.php |
| supplier    | /supplier   | supplier/dashboard.php |

---

## Data Models

### users
| Column      | Type         | Notes                          |
|-------------|--------------|--------------------------------|
| id          | INT PK AI    |                                |
| name        | VARCHAR(100) |                                |
| email       | VARCHAR(100) | unique                         |
| password    | VARCHAR(255) | bcrypt hashed                  |
| role        | ENUM         | owner, manager, receptionist, mechanic, partsman, supplier |
| is_active   | TINYINT(1)   | 1 = active, 0 = deactivated    |
| created_at  | TIMESTAMP    |                                |

### job_orders
| Column        | Type         | Notes                        |
|---------------|--------------|------------------------------|
| id            | INT PK AI    |                              |
| jo_number     | VARCHAR(20)  | unique, auto-generated       |
| customer_name | VARCHAR(100) |                              |
| vehicle_info  | VARCHAR(200) |                              |
| service_desc  | TEXT         |                              |
| status        | ENUM         | pending, in_progress, complete, approved |
| mechanic_id   | INT FK       | references users(id)         |
| created_by    | INT FK       | references users(id)         |
| created_at    | TIMESTAMP    |                              |
| updated_at    | TIMESTAMP    |                              |

### appointments
| Column        | Type         | Notes                        |
|---------------|--------------|------------------------------|
| id            | INT PK AI    |                              |
| customer_name | VARCHAR(100) |                              |
| vehicle_info  | VARCHAR(200) |                              |
| scheduled_at  | DATETIME     |                              |
| status        | ENUM         | scheduled, cancelled, done   |
| created_by    | INT FK       | references users(id)         |

### parts
| Column        | Type         | Notes                        |
|---------------|--------------|------------------------------|
| id            | INT PK AI    |                              |
| name          | VARCHAR(100) |                              |
| sku           | VARCHAR(50)  | unique                       |
| quantity      | INT          |                              |
| min_threshold | INT          | low-stock alert level        |
| unit_price    | DECIMAL(10,2)|                              |

### job_order_parts
| Column        | Type         | Notes                        |
|---------------|--------------|------------------------------|
| id            | INT PK AI    |                              |
| jo_id         | INT FK       | references job_orders(id)    |
| part_id       | INT FK       | references parts(id)         |
| quantity      | INT          |                              |
| issued_at     | TIMESTAMP    |                              |

### purchase_orders
| Column          | Type         | Notes                        |
|-----------------|--------------|------------------------------|
| id              | INT PK AI    |                              |
| po_number       | VARCHAR(20)  | unique, auto-generated       |
| supplier_id     | INT FK       | references users(id)         |
| part_id         | INT FK       | references parts(id)         |
| quantity        | INT          |                              |
| status          | ENUM         | pending, confirmed, declined, fulfilled |
| expected_delivery | DATE       |                              |
| created_at      | TIMESTAMP    |                              |

### audit_logs
| Column      | Type         | Notes                        |
|-------------|--------------|------------------------------|
| id          | INT PK AI    |                              |
| user_id     | INT FK       |                              |
| action      | VARCHAR(255) |                              |
| target      | VARCHAR(100) | table or entity affected     |
| created_at  | TIMESTAMP    |                              |

---

## Error Handling

- Database errors are caught via PDO exceptions; a generic error message is shown to the user, and the actual error is logged server-side.
- Form validation is done server-side with inline error messages returned to the form.
- Unauthorized access redirects to `index.php?error=unauthorized` which displays a brief message.
- Low-stock and overdue JO alerts are displayed as colored banners on the relevant dashboards.

---

## Testing Strategy

- Manual walkthrough of each role's login and dashboard redirect.
- Form submission tests for Job Order creation (valid and missing fields).
- Inventory deduction verification after issuing parts to a JO.
- PO status flow: create → supplier confirm → partsman notified → stock updated.
- Role guard test: attempt to access `/owner/dashboard.php` while logged in as a mechanic — expect redirect.

---

## Design Decisions

- Plain PHP + PDO chosen to match the XAMPP/htdocs environment with no dependency on Composer or a framework.
- Role folders mirror the requirement for physical separation of each role's interface and logic.
- Bootstrap is used for responsive, consistent UI across all role dashboards without custom CSS overhead.
- bcrypt (`password_hash`) is used for all stored passwords — no plain-text or MD5.
- Sessions are used for auth state; no JWT needed for this server-rendered architecture.
