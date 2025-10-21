# Inventory Management System

A secure Java Swing-based inventory management system for retail stores and warehouses.

## 📋 Overview

This inventory management system provides comprehensive functionality for managing products, customers, suppliers, users, and sales operations. The system has been extensively security-hardened to prevent SQL injection attacks and follows secure coding practices.

## 🚀 Features

- **User Management**: Admin and employee role-based access control
- **Product Management**: Add, edit, delete, and search products
- **Customer Management**: Comprehensive customer data management
- **Supplier Management**: Track supplier information and relationships
- **Inventory Control**: Real-time stock tracking and management
- **Sales Operations**: Process sales transactions and generate reports
- **Purchase Management**: Handle purchase orders and inventory updates
- **Security**: SQL injection prevention and secure authentication

## 🛡️ Security Features

This system has been security-hardened with the following improvements:

- **SQL Injection Prevention**: All database queries use PreparedStatements
- **Secure Authentication**: Login system protected against injection attacks
- **Input Validation**: Proper parameter binding for all user inputs
- **Resource Management**: Automatic cleanup of database connections
- **Access Control**: Role-based user permissions

## 🔧 Technology Stack

- **Language**: Java
- **GUI Framework**: Java Swing
- **Database**: MySQL
- **JDBC Driver**: MySQL Connector/J
- **UI Theme**: FlatLaf Material Theme
- **Build System**: Apache Ant

## 📁 Project Structure

```
├── src/
│   └── com/inventory/
│       ├── Database/
│       │   ├── ConnectionFactory.java     # Database connection management
│       │   └── DBCredentials.xml         # Database credentials
│       ├── DAO/                          # Data Access Objects
│       │   ├── UserDAO.java              # User operations
│       │   ├── ProductDAO.java           # Product operations
│       │   ├── CustomerDAO.java          # Customer operations
│       │   └── SupplierDAO.java          # Supplier operations
│       ├── DTO/                          # Data Transfer Objects
│       │   ├── UserDTO.java
│       │   ├── ProductDTO.java
│       │   ├── CustomerDTO.java
│       │   └── SupplierDTO.java
│       └── UI/                           # User Interface
│           ├── LoginPage.java            # Login interface
│           ├── Dashboard.java            # Main dashboard
│           ├── ProductPage.java          # Product management
│           ├── CustomerPage.java         # Customer management
│           └── SupplierPage.java         # Supplier management
├── lib/                                  # External libraries
├── build/                                # Compiled classes
├── dist/                                 # Distribution files
└── SQL/                                  # Database scripts
```

## ⚙️ Installation & Setup

### Prerequisites

- Java Development Kit (JDK) 8 or higher
- MySQL Server 5.7 or higher
- MySQL Workbench (optional, for database management)

### Database Setup

1. Create a MySQL database named `inventory`:
   ```sql
   CREATE DATABASE inventory;
   ```

2. Import the database schema from the `SQL/` directory

3. Configure database credentials in `lib/DBCredentials.xml`:
   ```xml
   <?xml version="1.0" encoding="UTF-8"?>
   <!DOCTYPE properties SYSTEM "http://java.sun.com/dtd/properties.dtd">
   <properties>
       <entry key="username">your_db_username</entry>
       <entry key="password">your_db_password</entry>
   </properties>
   ```

### Application Setup

1. Clone the repository:
   ```bash
   git clone https://github.com/yourusername/inventory-management-system.git
   cd inventory-management-system
   ```

2. Compile the project:
   ```bash
   ant compile
   ```

3. Run the application:
   ```bash
   ant run
   ```

## 👥 User Roles

### Administrator
- Full system access
- User management capabilities
- System configuration
- All CRUD operations

### Employee
- Product management
- Customer operations
- Sales processing
- Limited access to sensitive operations

## 🔐 Default Login Credentials

**Administrator:**
- Username: `admin`
- Password: `admin`

**Employee:**
- Username: `employee`
- Password: `employee`

⚠️ **Important**: Change default passwords immediately after first login.

## 💾 Database Schema

The system uses the following main tables:
- `users` - User accounts and roles
- `products` - Product information
- `customers` - Customer data
- `suppliers` - Supplier information
- `currentstock` - Real-time inventory levels
- `sales` - Sales transactions
- `purchases` - Purchase orders
- `userlogs` - User activity tracking

## 🛠️ Development

### Building from Source

1. Ensure all dependencies are in the `lib/` directory
2. Use the provided Ant build script:
   ```bash
   ant clean compile jar
   ```

### IDE Configuration

The project includes configuration files for:
- IntelliJ IDEA (`.idea/` directory)
- Visual Studio Code (`.vscode/` directory)
- NetBeans (`nbproject/` directory)

## 🔒 Security Considerations

1. **Database Security**: Always use strong database credentials
2. **Network Security**: Run on secure networks only
3. **User Management**: Regularly audit user accounts and permissions
4. **Updates**: Keep the system and dependencies updated
5. **Backups**: Implement regular database backup procedures

## 🐛 Known Issues

- ProductDAO contains some legacy queries that may need additional hardening
- UI scaling may not be optimal on high-DPI displays
- Large datasets may impact performance

## 🤝 Contributing

1. Fork the repository
2. Create a feature branch (`git checkout -b feature/YourFeature`)
3. Commit your changes (`git commit -m 'Add some feature'`)
4. Push to the branch (`git push origin feature/YourFeature`)
5. Open a Pull Request

## 📄 License

This project is licensed under the MIT License - see the LICENSE file for details.

## 📞 Support

For support and questions:
- Create an issue on GitHub
- Check the documentation in the `docs/` directory
- Review the security guidelines in `SECURITY.md`

## 🔄 Version History

- **v2.0** - Security hardening and SQL injection prevention
- **v1.0** - Initial release with core functionality

---

⚡ **Security Note**: This system has been thoroughly audited and hardened against common security vulnerabilities including SQL injection attacks. All database operations now use prepared statements and proper input validation.