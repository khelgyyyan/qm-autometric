# Autometric DB — Entity Relationship Diagram

```mermaid
erDiagram

  roles {
    TINYINT id PK
    VARCHAR name
  }

  users {
    INT id PK
    TINYINT role_id FK
    VARCHAR name
    VARCHAR email
    VARCHAR password
    TINYINT is_active
    TIMESTAMP created_at
  }

  customers {
    INT id PK
    VARCHAR name
    VARCHAR phone
    VARCHAR email
    TEXT address
  }

  vehicles {
    INT id PK
    INT customer_id FK
    VARCHAR plate_number
    VARCHAR make
    VARCHAR model
    YEAR year
    VARCHAR color
  }

  appointments {
    INT id PK
    INT customer_id FK
    INT vehicle_id FK
    DATETIME scheduled_at
    TEXT notes
    ENUM status
    INT created_by FK
  }

  job_orders {
    INT id PK
    VARCHAR jo_number
    INT customer_id FK
    INT vehicle_id FK
    INT appointment_id FK
    TEXT service_desc
    ENUM status
    INT mechanic_id FK
    INT created_by FK
    INT approved_by FK
    TINYINT overdue_flag
  }

  jo_status_history {
    INT id PK
    INT jo_id FK
    INT changed_by FK
    VARCHAR old_status
    VARCHAR new_status
    TEXT notes
    TIMESTAMP changed_at
  }

  parts {
    INT id PK
    VARCHAR sku
    VARCHAR name
    DECIMAL unit_price
    INT quantity
    INT min_threshold
  }

  job_order_parts {
    INT id PK
    INT jo_id FK
    INT part_id FK
    INT quantity
    DECIMAL unit_price
    INT issued_by FK
    TIMESTAMP issued_at
  }

  suppliers {
    INT id PK
    INT user_id FK
    VARCHAR company_name
    VARCHAR contact_name
    VARCHAR phone
    VARCHAR email
  }

  purchase_orders {
    INT id PK
    VARCHAR po_number
    INT supplier_id FK
    INT part_id FK
    INT quantity
    DECIMAL unit_price
    ENUM status
    DATE expected_delivery
    INT created_by FK
  }

  audit_logs {
    INT id PK
    INT user_id FK
    VARCHAR action
    VARCHAR target
    INT target_id
    TIMESTAMP created_at
  }

  roles         ||--o{ users             : "has"
  users         ||--o{ appointments      : "creates"
  users         ||--o{ job_orders        : "creates (receptionist)"
  users         ||--o{ job_orders        : "assigned (mechanic)"
  users         ||--o{ job_orders        : "approves (manager)"
  users         ||--o{ jo_status_history : "logs"
  users         ||--o{ job_order_parts   : "issues (partsman)"
  users         ||--|{ suppliers         : "is"
  users         ||--o{ purchase_orders   : "creates (partsman)"
  users         ||--o{ audit_logs        : "generates"

  customers     ||--o{ vehicles          : "owns"
  customers     ||--o{ appointments      : "books"
  customers     ||--o{ job_orders        : "has"

  vehicles      ||--o{ appointments      : "scheduled for"
  vehicles      ||--o{ job_orders        : "serviced by"

  appointments  ||--o| job_orders        : "converts to"

  job_orders    ||--o{ jo_status_history : "tracks"
  job_orders    ||--o{ job_order_parts   : "uses"

  parts         ||--o{ job_order_parts   : "issued via"
  parts         ||--o{ purchase_orders   : "ordered in"

  suppliers     ||--o{ purchase_orders   : "receives"
```
