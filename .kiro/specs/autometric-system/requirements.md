# Requirements Document

## Introduction

The Autometric System is a role-based automotive shop management platform. It provides separate portals and access controls for six roles: Owner, Manager, Receptionist (Admin), Mechanic, Partsman, and Supplier. Each role has a dedicated folder/module with features scoped to their responsibilities — from job order management and parts inventory to supplier coordination and financial oversight.

## Glossary

- **System**: The Autometric System web application
- **Owner**: The business owner with full access to all modules and reports
- **Manager**: Shop floor manager overseeing operations, job orders, and staff
- **Receptionist**: Front-desk admin who handles customer intake, appointments, and job order creation
- **Mechanic**: Technician who views assigned job orders and updates repair progress
- **Partsman**: Staff responsible for managing parts inventory and issuing parts to job orders
- **Supplier**: External vendor who supplies parts; has a limited portal to view and respond to purchase orders
- **Job Order (JO)**: A work order created for a vehicle repair or service job
- **Purchase Order (PO)**: A request sent to a supplier to procure parts
- **Role**: A defined set of permissions and access rights assigned to a user

---

## Requirements

### Requirement 1 — Role-Based Access Control

**User Story:** As an Owner, I want each staff member to access only the features relevant to their role, so that the system remains secure and organized.

#### Acceptance Criteria

1. WHEN a user logs in, THE System SHALL redirect the user to the dashboard corresponding to their assigned role.
2. WHILE a user is authenticated, THE System SHALL restrict navigation and data access to resources permitted for that user's role.
3. IF a user attempts to access a route outside their role's permissions, THEN THE System SHALL return an access-denied response and redirect to the user's home dashboard.
4. THE System SHALL support the following roles: Owner, Manager, Receptionist, Mechanic, Partsman, and Supplier.
5. WHEN an Owner creates a user account, THE System SHALL require assignment of exactly one role to that account.

---

### Requirement 2 — Receptionist (Admin) Portal

**User Story:** As a Receptionist, I want to manage customer check-ins, appointments, and job orders, so that I can efficiently coordinate vehicle service intake.

#### Acceptance Criteria

1. WHEN a customer arrives, THE System SHALL allow the Receptionist to create a new Job Order with vehicle details, customer information, and service description.
2. THE System SHALL allow the Receptionist to schedule, update, and cancel customer appointments.
3. WHEN a Job Order is created, THE System SHALL assign a unique JO number and record the creation timestamp.
4. WHILE a Job Order is open, THE System SHALL allow the Receptionist to view the current status of the job.
5. IF a required customer field is left blank, THEN THE System SHALL display a validation error and prevent Job Order submission.

---

### Requirement 3 — Mechanic Portal

**User Story:** As a Mechanic, I want to view my assigned job orders and update repair progress, so that management can track work in real time.

#### Acceptance Criteria

1. WHEN a Mechanic logs in, THE System SHALL display only the Job Orders assigned to that Mechanic.
2. WHEN a Mechanic updates the status of a Job Order, THE System SHALL record the status change with a timestamp.
3. THE System SHALL allow the Mechanic to add labor notes or remarks to a Job Order.
4. IF a Job Order is marked complete by the Mechanic, THEN THE System SHALL notify the Manager for final review.
5. WHILE a Job Order is in progress, THE System SHALL display the parts issued to that job from the Partsman module.

---

### Requirement 4 — Partsman Portal

**User Story:** As a Partsman, I want to manage parts inventory and issue parts to job orders, so that mechanics have the materials they need.

#### Acceptance Criteria

1. THE System SHALL allow the Partsman to view current stock levels for all parts.
2. WHEN a part is issued to a Job Order, THE System SHALL deduct the issued quantity from available stock.
3. IF stock for a part falls below a defined minimum threshold, THEN THE System SHALL display a low-stock alert to the Partsman.
4. THE System SHALL allow the Partsman to request replenishment by generating a Purchase Order for Supplier review.
5. WHEN a PO is fulfilled, THE System SHALL update the inventory stock level accordingly.

---

### Requirement 5 — Supplier Portal

**User Story:** As a Supplier, I want to view and respond to purchase orders, so that I can fulfill parts requests for the shop.

#### Acceptance Criteria

1. WHEN a Purchase Order is sent to a Supplier, THE System SHALL make the PO visible in the Supplier's portal.
2. THE System SHALL allow the Supplier to confirm or decline a Purchase Order.
3. WHEN a Supplier confirms a PO, THE System SHALL update the PO status and notify the Partsman.
4. WHILE a PO is pending, THE System SHALL display the expected delivery date field for the Supplier to fill in.
5. IF a Supplier declines a PO, THEN THE System SHALL notify the Partsman and prompt creation of an alternate PO.

---

### Requirement 6 — Manager Portal

**User Story:** As a Manager, I want to oversee job orders, staff performance, and daily operations, so that the shop runs efficiently.

#### Acceptance Criteria

1. THE System SHALL allow the Manager to view all active, pending, and completed Job Orders.
2. WHEN a Mechanic marks a Job Order complete, THE System SHALL present the Manager with a final review and approval action.
3. THE System SHALL allow the Manager to assign or reassign Job Orders to Mechanics.
4. WHILE logged in, THE System SHALL provide the Manager with a daily summary of job orders by status.
5. IF a Job Order has been open beyond a configurable number of hours, THEN THE System SHALL flag the Job Order as overdue in the Manager's dashboard.

---

### Requirement 7 — Owner Portal

**User Story:** As an Owner, I want full visibility into operations, finances, and user management, so that I can make informed business decisions.

#### Acceptance Criteria

1. THE System SHALL allow the Owner to create, edit, deactivate, and assign roles to user accounts.
2. THE System SHALL provide the Owner with sales and revenue reports filterable by date range.
3. WHEN a report is requested, THE System SHALL generate and display the report within 3 seconds for data sets up to 10,000 records.
4. THE System SHALL allow the Owner to view audit logs of all role-based actions performed within the System.
5. WHERE financial reporting is enabled, THE System SHALL summarize total revenue, parts costs, and labor costs per period.
