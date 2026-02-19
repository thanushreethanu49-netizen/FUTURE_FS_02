# Mini CRM - Client Lead Management System

A complete PHP and MySQL-based Client Lead Management System for managing business leads and clients.

## Features

### Public Features
- **Home Page**: Displays available products/services in card format
- **Contact Form**: Enquiry form with product selection, saves to database

### Admin Features
- **Secure Login**: Authentication using database credentials
- **Dashboard**: Overview with lead/client counts and recent enquiries
- **Lead Management**: View all leads, update status, convert to clients
- **Client Management**: View clients, update payment status
- **Session Management**: Protected admin area with logout

## Database Schema

- **admin**: Admin user credentials
- **products**: Available products/services
- **leads**: Contact form submissions with status tracking
- **clients**: Converted leads with payment tracking

## Setup Instructions

1. **Install PHP and MySQL** (XAMPP recommended)
2. **Database Setup**:
   ```bash
   mysql -u root -p < config/schema.sql
   ```
3. **Configure Database**: Edit `config/db.php` with your credentials
4. **Access Application**:
   - Public: `http://localhost/mini_crm/`
   - Admin: `http://localhost/mini_crm/admin/login.php`

## Project Structure

```
mini_crm/
├── assets/
│   ├── css/style.css
│   ├── js/script.js
│   └── images/
├── admin/
│   ├── login.php
│   ├── dashboard.php
│   ├── leads.php
│   ├── clients.php
│   └── logout.php
├── config/
│   ├── db.php
│   └── schema.sql
├── includes/
├── index.php
├── contact.php
└── README.md
```

## Security Features

- Prepared statements for SQL injection prevention
- Session-based authentication
- Input validation and sanitization
- Protected admin routes

## Usage

1. **Submit Enquiries**: Use contact form to create leads
2. **Admin Login**: Use admin credentials from database
3. **Manage Leads**: Update status, convert interested leads to clients
4. **Track Clients**: Monitor payment status and confirmations

## Sample Data

The schema includes sample products, admin user, and test leads for immediate testing.

## Technologies Used

- PHP 7+
- MySQL 5.7+
- HTML5/CSS3
- JavaScript (Basic)