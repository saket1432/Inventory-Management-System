# Quick Deployment Guide

## 🚀 Getting Started

### 1. Prerequisites
- Java 8+ installed
- MySQL Server running
- Git installed

### 2. Clone and Setup
```bash
git clone <your-repo-url>
cd inventory-management-system
```

### 3. Database Setup
```bash
# Login to MySQL
mysql -u root -p

# Create database and run schema
source SQL/inventory_schema.sql
```

### 4. Configure Database Credentials
```bash
# Copy sample credentials file
cp lib/DBCredentials.xml.sample lib/DBCredentials.xml

# Edit with your database details
nano lib/DBCredentials.xml
```

### 5. Build and Run
```bash
# Compile
ant compile

# Run application
ant run
```

### 6. First Login
- **Admin**: username: `admin`, password: `admin`
- **Employee**: username: `employee`, password: `employee`

⚠️ **Change default passwords immediately!**

## 🔧 Project Structure
```
inventory-management-system/
├── src/                    # Source code (security hardened)
│   └── com/inventory/
│       ├── DAO/           # Data Access Objects (SQL injection safe)
│       ├── Database/      # Database connection management
│       ├── DTO/           # Data Transfer Objects
│       └── UI/            # User Interface components
├── lib/                   # External libraries and dependencies
├── SQL/                   # Database schema and scripts
├── build.xml              # Ant build configuration
├── README.md              # Complete documentation
├── SECURITY.md            # Security improvements and guidelines
└── LICENSE                # MIT License

## 📋 Features Checklist
- [x] Secure login system (SQL injection protected)
- [x] User management (Admin/Employee roles)
- [x] Product inventory management
- [x] Customer and supplier management
- [x] Sales and purchase tracking
- [x] Real-time stock monitoring
- [x] Audit trail and user logs

## 🛡️ Security Features
- **SQL Injection Protection**: All queries use PreparedStatements
- **Role-Based Access**: Admin and employee permissions
- **Input Validation**: Proper parameter binding
- **Resource Management**: Automatic connection cleanup
- **Audit Logging**: User activity tracking

## 📞 Support
- Read the full [README.md](README.md) for detailed documentation
- Check [SECURITY.md](SECURITY.md) for security guidelines
- Report issues via GitHub Issues
- Review database schema in `SQL/inventory_schema.sql`

---
**Version**: 2.0 (Security Hardened)
**Last Updated**: October 2025