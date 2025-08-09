# 📮 EthiPost Office Database Management System

A comprehensive PostgreSQL database system designed for managing Ethiopian post office operations, including package tracking, customer management, delivery coordination, and payment processing.

## 🚀 Project Overview

This database management system provides a complete solution for post office operations across Ethiopia, featuring real-time package tracking, automated notifications, and comprehensive reporting capabilities.

### 🎯 Key Features

- **📦 Package Management**: Complete package lifecycle tracking from registration to delivery
- **👥 Customer Management**: Customer profiles with delivery preferences and contact information
- **🚚 Delivery Coordination**: Staff assignment and delivery status tracking
- **💳 Payment Processing**: Multiple payment methods with transaction history
- **📍 Multi-Location Support**: Support for post offices across Ethiopian cities
- **🔔 Notification System**: Automated customer notifications for package status updates

## 📊 Database Schema

### Core Tables

| Table | Description | Key Features |
|-------|-------------|--------------|
| `customer` | Customer information and preferences | Email notifications, delivery time preferences |
| `post_office` | Post office locations across Ethiopia | Location-based package routing |
| `package` | Package details and tracking | Weight-based pricing, status tracking |
| `delivery_staff` | Delivery personnel management | Staff assignment and contact details |
| `delivery` | Delivery tracking and coordination | Real-time status updates |
| `payment` | Payment processing and history | Multiple payment methods support |
| `notification` | Customer communication system | Automated status notifications |

### 🏗️ Entity Relationship Overview

```
Customer ──────┐
               │
               ▼
            Package ────── Post Office
               │
               ├── Payment
               │
               ├── Delivery ── Delivery Staff
               │
               └── Notification
```

## 🛠️ Technical Specifications

- **Database**: PostgreSQL 17.4
- **Encoding**: UTF-8
- **Total Tables**: 7 interconnected tables
- **Sample Data**: 12+ customers, 11 post offices, 16 packages
- **Geographic Coverage**: Major Ethiopian cities (Addis Ababa, Mekelle, Dire Dawa, etc.)

## 📁 Project Structure

```
📦 EthiPost-Office-DB/
├── 📄 README.md                    # Project documentation
├── 🗃️ database/
│   ├── 📋 schema.sql               # Complete database schema with sample data
│   ├── 🔍 queries/
│   │   ├── select_join.sql         # Complex JOIN queries
│   │   └── update_delete.sql       # Data modification queries
│   └── 📊 summary.sql              # Database summary and statistics
├── 📖 docs/
│   ├── 🎯 MiniGit_Report.md        # Technical implementation report
│   └── 📋 PostOffice_Project.docx  # Project documentation
└── 📜 LICENSE                      # MIT License
```

## 🚦 Getting Started

### Prerequisites

- PostgreSQL 17.4 or higher
- Database management tool (pgAdmin, DBeaver, or psql)

### Installation

1. **Clone the repository**
   ```bash
   git clone https://github.com/yourusername/EthiPost-Office-DB.git
   cd EthiPost-Office-DB
   ```

2. **Create the database**
   ```sql
   CREATE DATABASE ethipost_office;
   ```

3. **Import the schema and data**
   ```bash
   psql -U postgres -d ethipost_office -f database/schema.sql
   ```

4. **Verify installation**
   ```sql
   SELECT COUNT(*) FROM customer;  -- Should return 12
   SELECT COUNT(*) FROM package;   -- Should return 16
   ```

## 📝 Sample Queries

### Package Tracking with Customer Details
```sql
SELECT 
    p.package_id,
    p.weight,
    p.package_type,
    p.delivery_status,
    c.cus_name,
    po.post_office_name 
FROM package p
JOIN customer c ON p.cus_id = c.cus_id
JOIN post_office po ON p.post_office_id = po.post_office_id;
```

### Delivery Staff Performance
```sql
SELECT 
    ds.staff_id,
    ds.staff_name,
    d.delivery_date,
    d.delivery_status
FROM delivery_staff ds
JOIN delivery d ON ds.staff_id = d.Staff_id;
```

## 🎯 Use Cases

- **Post Office Management**: Complete operational oversight
- **Package Tracking**: Real-time delivery status monitoring  
- **Customer Service**: Quick access to customer and package information
- **Staff Coordination**: Delivery assignment and performance tracking
- **Financial Reporting**: Payment method analysis and revenue tracking
- **Geographic Analysis**: Location-based service optimization

## 🏢 Supported Locations

The system currently supports major Ethiopian cities:

- 🏙️ **Addis Ababa** - Main hub (Postal Code: 1000)
- 🏔️ **Mekelle** - Northern region (Postal Code: 2000)  
- 🚂 **Dire Dawa** - Eastern corridor (Postal Code: 3000)
- 🌊 **Hawassa** - Southern region (Postal Code: 4000)
- 🏞️ **Bahir Dar** - Northwestern region (Postal Code: 5000)
- ☕ **Jimma** - Southwest region (Postal Code: 6000)
- 🏭 **Adama** - Central region (Postal Code: 7000)
- 🕌 **Harar** - Eastern heritage city (Postal Code: 8000)

## 🤝 Contributing

We welcome contributions! Please see our [Contributing Guidelines](CONTRIBUTING.md) for details.

### Development Setup

1. Fork the repository
2. Create a feature branch
3. Make your changes
4. Test with sample data
5. Submit a pull request

## 📊 Database Statistics

- **Total Records**: 100+ across all tables
- **Relationships**: 6 foreign key relationships
- **Data Types**: Numeric, VARCHAR, TEXT, DATE, TIME
- **Constraints**: Primary keys, foreign keys, NOT NULL constraints

## 🔮 Future Enhancements

- [ ] Real-time tracking API integration
- [ ] Mobile app compatibility
- [ ] Advanced analytics dashboard
- [ ] Multi-language support (Amharic, Oromo)
- [ ] SMS notification integration
- [ ] Barcode/QR code generation
- [ ] Route optimization algorithms

## 📄 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## 👨‍💻 Author

**Ebise Tekle**
- 📧 Email: [your-email@example.com]
- 💼 LinkedIn: [Your LinkedIn Profile]
- 🐙 GitHub: [@yourusername]

## 🙏 Acknowledgments

- Ethiopian Postal Service for operational insights
- PostgreSQL community for excellent documentation
- Contributors and reviewers

---

<div align="center">

**⭐ Star this repository if you found it helpful!**

Made with ❤️ for Ethiopian Post Office modernization

</div>
