# Rails 8 Blog Project

A modern, simple blog application built with **Ruby on Rails 8.1** and **Ruby 3.4.8**. This project demonstrates a classic Blog structure with Posts, Categories, and Comments, featuring a premium design with vanilla CSS.

## Features

- **Posts Management**: Full CRUD (Create, Read, Update, Delete) functionality for blog posts.
- **Category System**: Organizes posts into different topics (Technology, Movies, Gaming, etc.).
- **Comments**: Real-time interaction allowing users to comment on specific posts.
- **Modern UI**: A clean, responsive design using custom CSS variables (Glassmorphism-inspired, card layouts, and smooth hover effects).
- **Seeded Data**: Ready-to-use sample data using the `Faker` gem for testing and development.

## Tech Stack

- **Framework**: Ruby on Rails 8.1.x
- **Language**: Ruby 3.4.8
- **Database**: SQLite3
- **Frontend**: 
  - Hotwire (Turbo & Stimulus)
  - JavaScript Import Maps
  - Custom Vanilla CSS
- **Testing/Development**:
  - Faker (for realistic sample data)
  - Debug gem

## Prerequisites

Ensure you have the following installed:
- Ruby 3.4.8
- Rails 8.1
- SQLite3

## Installation & Setup

1. **Clone the repository**:
   ```bash
   git clone <repository-url>
   cd ror-q1-2026-ror-8-parte-1-9/blog
   ```

2. **Install dependencies**:
   ```bash
   bundle install
   ```

3. **Database setup**:
   ```bash
   bin/rails db:prepare
   ```

4. **Seed the database**:
   ```bash
   bin/rails db:seed
   ```

5. **Start the server**:
   ```bash
   bin/rails server
   ```

Visit `http://localhost:3000` to see the application in action.

## Database Schema

- **Category**: `name` (unique)
- **Post**: `title`, `body`, `author`, `category_id` (foreign key)
- **Comment**: `author_name`, `content`, `post_id` (foreign key)

## Design Philosophy

The application uses a **custom CSS design system** defined in `application.css`. It features:
- A soft color palette using CSS variables (`--primary-color`, `--bg-color`).
- Hover animations for interactive cards.
- Semantic HTML for better accessibility and SEO.

---
*Created for RoR Q1 2026 Training*
