# 🗄️ MySQL Database Scripts

This folder contains the SQL scripts used to build the database for the Manufacturing Inventory Management System.

## Database
**Database Name:** `manufacturing_db`

## Database Tables

- `suppliers`
- `manufacturers`
- `materials`
- `stock_transactions`

## Database Objects

**Views**
- `material_stock_view`
- `low_stock_view`
- `supplier_inventory_view`
- `stock_balance_view`

**Stored Procedures**
- `AddStock`
- `RemoveStock`
- `GetLowStockMaterials`
- `GetMaterialByID`

## SQL Concepts Used

- Primary and Foreign Keys
- Joins and Aggregate Functions
- GROUP BY and CASE WHEN
- Views and Stored Procedures
- Transactions and Error Handling

## Execution

Open `manufacturing_inventory_system.sql` in MySQL Workbench and execute the scripts in the appropriate order to set up the database.

For complete project information, see the [Main Project README](../README.md).
