# ShortURL - Enterprise URL Management System

ShortURL is a high-performance URL management platform architected with **Ruby on Rails 8.0**. This project serves as a comprehensive reference implementation for **Active Record** design patterns, integrating sophisticated data persistence logic with a modern, high-fidelity "Glassmorphism" user interface.

---

## 💎 Core Capabilities

- **Dynamic URL Transformation**: Implementation of non-sequential, collision-resistant alphanumeric shortcode generation.
- **Advanced UI/UX Architecture**: A custom-engineered design system featuring hardware-accelerated translucent surfacing (Glassmorphism) and optimized typography via the *Outfit* typeface.
- **Robust Identity Management**: Secured via the native Rails 8 Authentication layer, including encrypted session management and automated credential recovery workflows.
- **Analytical Telemetry**: Integrated click-tracking engine providing real-time engagement data for every managed asset.
- **Adaptive Responsiveness**: Fluid layout engine ensuring optimal performance and visual consistency across mobile, tablet, and desktop environments.

---

## 📚 Active Record Implementation & Architecture

This application represents a rigorous practical application of the **Active Record Basics** documentation. Below is a breakdown of the architectural concepts implemented:

### 1. Convention over Configuration (Chapter 2)
- **Model-to-Schema Mapping**: Strict adherence to Rails naming conventions (e.g., `Link` model inherently mapping to the `links` database table) facilitates a seamless ORM interface.
- **Schema Integrity**: Utilization of standardized primary keys, foreign keys (`user_id`), and reserved timestamp columns (`created_at`, `updated_at`) for automated lifecycle tracking.

### 2. CRUD Operations & Persistence (Chapter 5)
- **Creation**: Leverages the `build` and `save` pattern within the `LinksController` to ensure secure object instantiation within the user's scope.
- **Retrieval**: Implementation of optimized queries using `order(created_at: :desc)` for high-performance dashboard rendering.
- **Update Logic**: Utilization of atomic update methods like `increment!` to handle high-concurrency telemetry data.

### 3. Data Integrity & Validations (Chapter 6)
A comprehensive validation strategy is enforced at the model level to ensure schema reliability:
```ruby
validates :original_url, presence: true, format: URI::regexp(%w[http https])
validates :short_code, uniqueness: true
```

### 4. Lifecycle Callbacks (Chapter 7)
Logic automation is achieved through Active Record lifecycle hooks, ensuring data consistency without manual intervention:
- `before_validation`: Atomic generation of shortcodes prior to record validation.
- `before_create`: Guaranteed initialization of analytical counters to zero-state.

### 5. Schema Evolution via Migrations (Chapter 8)
Managed database evolution through idempotent migrations, including optimized B-tree indexing on the `short_code` column for sub-millisecond lookups.

### 6. Relational Associations (Chapter 9)
Implementation of structured relational hierarchies:
- **User**: `has_many :links` (Owner of the data assets).
- **Link**: `belongs_to :user` (Scoped to the authenticated entity).

---

## 🛠️ Technical Specification

- **Backend Framework**: Ruby on Rails 8.0.1 (YJIT enabled)
- **Language**: Ruby 3.4.8
- **Database Engine**: SQLite 3 (Utilizing WAL mode for enhanced concurrency)
- **Frontend Architecture**: Vanilla CSS Architecture utilizing Design Tokens (CSS Variables) and Glassmorphism surfacing logic.
- **Typography**: Google Fonts Inter-system (Outfit).

---

## ⚙️ Deployment & Setup

### Prerequisites
- Ruby 3.4.8 or higher
- Bundler 2.5 or higher

### Initialization
1. **Install Dependencies**:
   ```bash
   bundle install
   ```
2. **Database Provisioning**:
   ```bash
   bin/rails db:prepare
   ```
3. **Execution**:
   ```bash
   bin/rails server
   ```

## 📝 Engineering Notes
This system utilizes the native authentication primitives introduced in Rails 8, significantly reducing the application's external dependency footprint. The design system is modularized within `application.css`, allowing for streamlined theme modifications via design token updates.
