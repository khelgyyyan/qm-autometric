# Implementation Plan

- [x] 1. Set up project structure and database



  - Create all role folders: `admins/`, `manager/`, `owner/`, `mechanic/`, `partsman/`, `supplier/`
  - Create `config/`, `core/`, `assets/css`, `assets/js` directories
  - Write `config/db.php` with PDO connection using localhost/XAMPP credentials
  - Write the SQL schema for all tables: `users`, `job_orders`, `appointments`, `parts`, `job_order_parts`, `purchase_orders`, `audit_logs`
  - _Requirements: 1.1, 1.4_

- [ ] 2. Implement authentication
  - [ ] 2.1 Build login page and session logic
    - Write `index.php` with login form (email + password)
    - Write `core/auth.php` with `login_user()`, `require_role()`, and `logout()` helpers using bcrypt and PDO
    - Write `logout.php` to destroy session and redirect to login
    - _Requirements: 1.1, 1.2, 1.3_
  - [ ] 2.2 Implement role-based redirect after login
    - After successful login, redirect to `/{role}/dashboard.php` based on `$_SESSION['role']`
    - _Requirements: 1.1_
  - [ ]* 2.3 Write unit tests for auth helpers
    - Test `require_role()` blocks access for wrong roles
    - _Requirements: 1.2, 1.3_

- [ ] 3. Build Receptionist (admins) portal
  - [ ] 3.1 Create admins dashboard and job order creation form
    - Write `admins/dashboard.php` with session guard and summary of open JOs
    - Write `admins/job_orders.php` with form to create a JO (customer name, vehicle info, service description)
    - Implement server-side validation and unique JO number generation
    - _Requirements: 2.1, 2.3, 2.5_
  - [ ] 3.2 Implement appointment management
    - Write `admins/appointments.php` with create, update, and cancel flows
    - _Requirements: 2.2_
  - [ ] 3.3 Display JO status view
    - Show real-time status of all open JOs in the admins portal
    - _Requirements: 2.4_

- [ ] 4. Build Mechanic portal
  - [ ] 4.1 Create mechanic dashboard with assigned JOs
    - Write `mechanic/dashboard.php` showing only JOs assigned to the logged-in mechanic
    - _Requirements: 3.1_
  - [ ] 4.2 Implement JO status update and labor notes
    - Allow mechanic to change JO status and add remarks
    - Record status change with timestamp
    - On completion, trigger manager notification flag in DB
    - _Requirements: 3.2, 3.3, 3.4_
  - [ ] 4.3 Display issued parts on JO view
    - Show parts issued from partsman for each JO
    - _Requirements: 3.5_

- [ ] 5. Build Partsman portal
  - [ ] 5.1 Create partsman dashboard with inventory view
    - Write `partsman/dashboard.php` listing all parts with stock levels
    - Highlight parts below `min_threshold` with a low-stock alert
    - _Requirements: 4.1, 4.3_
  - [ ] 5.2 Implement parts issuance to job orders
    - Allow partsman to select a JO and issue parts, deducting stock from `parts` table
    - _Requirements: 4.2_
  - [ ] 5.3 Implement Purchase Order creation
    - Write `partsman/purchase_orders.php` to generate a PO for a supplier
    - _Requirements: 4.4_
  - [ ] 5.4 Handle PO fulfillment and stock update
    - When a PO is marked fulfilled, update `parts.quantity` accordingly
    - _Requirements: 4.5_

- [ ] 6. Build Supplier portal
  - [ ] 6.1 Create supplier dashboard with PO list
    - Write `supplier/dashboard.php` showing POs directed to the logged-in supplier
    - _Requirements: 5.1_
  - [ ] 6.2 Implement PO confirm/decline and delivery date
    - Allow supplier to confirm or decline a PO and enter expected delivery date
    - On confirm/decline, update PO status and set a notification flag for partsman
    - _Requirements: 5.2, 5.3, 5.4, 5.5_

- [ ] 7. Build Manager portal
  - [ ] 7.1 Create manager dashboard with all JO overview
    - Write `manager/dashboard.php` showing all JOs grouped by status
    - Flag JOs open beyond a configurable hour threshold as overdue
    - _Requirements: 6.1, 6.4, 6.5_
  - [ ] 7.2 Implement JO final review and approval
    - Allow manager to review and approve JOs marked complete by mechanics
    - _Requirements: 6.2_
  - [ ] 7.3 Implement JO assignment to mechanics
    - Allow manager to assign or reassign JOs to mechanic users
    - _Requirements: 6.3_

- [ ] 8. Build Owner portal
  - [ ] 8.1 Create owner dashboard with user management
    - Write `owner/dashboard.php`
    - Write `owner/users.php` with create, edit, deactivate, and role-assignment for user accounts
    - _Requirements: 7.1_
  - [ ] 8.2 Implement revenue and sales reports
    - Write `owner/reports.php` with date-range filter showing revenue, parts costs, and labor costs
    - _Requirements: 7.2, 7.3, 7.5_
  - [ ] 8.3 Implement audit log viewer
    - Write `owner/audit_logs.php` displaying all logged actions with user and timestamp
    - Log key actions (JO create, status change, PO create, user edit) to `audit_logs` table
    - _Requirements: 7.4_
