# 🏭 Manufacturing Inventory Management System

A Python and MySQL-based application designed to manage manufacturing materials, monitor stock levels, record inventory movements, and generate useful inventory reports.

This project demonstrates how Python can interact with a MySQL database to perform real-world inventory management operations.

## 🚀 Project Overview

The Manufacturing Inventory Management System helps manage raw materials and track stock movement in a manufacturing environment.

Users can view materials, add new materials, add or remove stock, and generate reports through a simple menu-driven Python application.

## 🛠️ Technologies Used

- **Python** – Application development and business logic
- **MySQL** – Relational database management
- **MySQL Connector** – Python-to-MySQL connectivity
- **Python-dotenv** – Secure database configuration using environment variables
- **VS Code** – Development environment
- **MySQL Workbench** – Database design and SQL execution

## ✨ Key Features

1. **View All Materials** – Display material details and available quantities.
2. **Add New Material** – Insert new materials into the database.
3. **Add Stock** – Increase inventory using a stored procedure.
4. **Remove Stock** – Reduce inventory with stock availability validation.
5. **Low Stock Report** – Identify materials below their minimum stock level.
6. **Supplier Inventory Report** – View supplier-wise material quantities and inventory value.
7. **Stock Movement Report** – Track current stock, total stock received, and total stock issued.

## 🗄️ Database Design

The project uses four main tables:

| Table | Purpose |
|---|---|
| `suppliers` | Stores supplier information |
| `manufacturers` | Stores manufacturer information |
| `materials` | Stores material details and current stock |
| `stock_transactions` | Records stock IN and OUT transactions |

### Database Concepts Implemented

- Primary Keys and Foreign Keys
- One-to-Many Relationships
- INNER JOIN and LEFT JOIN
- Aggregate Functions
- GROUP BY and CASE WHEN
- Views
- Stored Procedures
- Input Validation
- Transactions, COMMIT and ROLLBACK

### MySQL Views

- `material_stock_view`
- `low_stock_view`
- `supplier_inventory_view`
- `stock_balance_view`

### Stored Procedures

- `AddStock`
- `RemoveStock`
- `GetLowStockMaterials`
- `GetMaterialByID`

## 📁 Project Structure

```text
Manufacturing_Inventory_System/
│
├── Python/
│   ├── main.py
│   ├── db_connection.py
│   ├── test_connection.py
│   └── requirements.txt
│
├── SQL/
│   └── Database SQL Scripts
│
├── .gitignore
└── README.md
```

## ⚙️ Installation and Setup

### 1. Clone the Repository

```bash
git clone YOUR_GITHUB_REPOSITORY_URL
```

### 2. Navigate to the Python Folder

```bash
cd Manufacturing_Inventory_System/Python
```

### 3. Install Dependencies

```bash
pip install -r requirements.txt
```

### 4. Configure Database Credentials

Create a `.env` file inside the `Python` folder:

```env
DB_HOST=localhost
DB_USER=root
DB_PASSWORD=your_mysql_password
DB_NAME=manufacturing_db
DB_PORT=3306
```

Replace the placeholder with your own MySQL password.

### 5. Set Up the Database

- Open MySQL Workbench.
- Create the database named `manufacturing_db`.
- Execute the SQL scripts provided in the `SQL` folder in the correct order.
- Ensure the tables, views, and stored procedures are created.

### 6. Test the Database Connection

```bash
python test_connection.py
```

### 7. Run the Application

```bash
python main.py
```

## 📊 Project Highlights

- Managed a database containing 50 materials, 10 suppliers, and 10 manufacturers during development.
- Implemented stock IN and OUT tracking.
- Used stored procedures to handle stock operations and validation.
- Created database views to simplify inventory reporting.
- Connected Python with MySQL for database operations.
- Implemented a menu-driven interface for user interaction.

## 🎯 Learning Outcomes

Through this project, I gained practical experience in:

- Connecting Python applications with MySQL.
- Designing relational databases.
- Writing SQL queries, views, and stored procedures.
- Performing CRUD operations.
- Managing inventory transactions.
- Handling database errors and validating inputs.
- Organizing a Python project into reusable modules.

## 👨‍💻 Author

**Spandan Ghosh**

B.Tech – Computer Science and Engineering (Data Science), 2026

---

*This project was developed as a practical learning project to demonstrate Python programming, MySQL database management, and backend application development.*
