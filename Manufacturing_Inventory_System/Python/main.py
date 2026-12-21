
from db_connection import create_connection


# 1. View all materials
def view_materials():
    connection = create_connection()
    if connection:
        cursor = connection.cursor()
        cursor.execute("SELECT * FROM materials")
        records = cursor.fetchall()

        print("\n" + "-" * 85)
        print(f"{'ID':<5} {'Material':<20} {'Category':<15} {'Quantity':<10} {'Min Stock':<12} {'Price':<10}")
        print("-" * 85)

        for row in records:
            print(f"{row[0]:<5} {row[1]:<20} {row[2]:<15} {row[3]:<10} {row[4]:<12} {row[5]:<10}")

        print("-" * 85)
        print(f"Total Materials: {len(records)}")

        cursor.close()
        connection.close()


# 2. Add new material
def add_material():
    connection = create_connection()
    if connection:
        cursor = connection.cursor()
        try:
            name = input("Enter material name: ")
            category = input("Enter category: ")
            quantity = int(input("Enter quantity: "))
            minimum_stock = int(input("Enter minimum stock: "))
            price = float(input("Enter price: "))
            supplier_id = int(input("Enter supplier ID (1-10): "))
            manufacturer_id = int(input("Enter manufacturer ID (1-10): "))

            query = """
            INSERT INTO materials
            (material_name, category, quantity, minimum_stock, price,
             supplier_id, manufacturer_id)
            VALUES (%s, %s, %s, %s, %s, %s, %s)
            """

            values = (name, category, quantity, minimum_stock, price,
                      supplier_id, manufacturer_id)

            cursor.execute(query, values)
            connection.commit()
            print("Material added successfully!")

        except Exception as error:
            connection.rollback()
            print("Error:", error)

        finally:
            cursor.close()
            connection.close()


# 3. Add stock
def add_stock():
    connection = create_connection()
    if connection:
        cursor = connection.cursor()
        try:
            material_id = int(input("Enter Material ID: "))
            quantity = int(input("Enter quantity to add: "))

            cursor.callproc("AddStock", [material_id, quantity])
            connection.commit()
            print("Stock added successfully!")

        except Exception as error:
            connection.rollback()
            print("Error:", error)

        finally:
            cursor.close()
            connection.close()


# 4. Remove stock
def remove_stock():
    connection = create_connection()
    if connection:
        cursor = connection.cursor()
        try:
            material_id = int(input("Enter Material ID: "))
            quantity = int(input("Enter quantity to remove: "))

            cursor.callproc("RemoveStock", [material_id, quantity])
            print("Stock removed successfully!")

        except Exception as error:
            print("Error:", error)

        finally:
            cursor.close()
            connection.close()


# 5. Low stock report
def low_stock_report():
    connection = create_connection()
    if connection:
        cursor = connection.cursor()
        cursor.execute("SELECT * FROM low_stock_view")
        records = cursor.fetchall()

        print("\n========== LOW STOCK REPORT ==========")

        if records:
            print(f"{'ID':<8} {'Material':<25} {'Quantity':<12} {'Min Stock':<12} {'Shortage':<12}")
            print("-" * 70)

            for row in records:
                print(f"{row[0]:<8} {row[1]:<25} {row[2]:<12} {row[3]:<12} {row[4]:<12}")
        else:
            print("No materials are currently below minimum stock.")

        cursor.close()
        connection.close()


# 6. Supplier inventory report
def supplier_report():
    connection = create_connection()
    if connection:
        cursor = connection.cursor()
        cursor.execute("SELECT * FROM supplier_inventory_view")
        records = cursor.fetchall()

        print("\n========== SUPPLIER INVENTORY REPORT ==========")
        print(f"{'ID':<8} {'Supplier':<25} {'Materials':<12} {'Quantity':<12} {'Value':<15}")
        print("-" * 75)

        for row in records:
            print(f"{row[0]:<8} {row[1]:<25} {row[2]:<12} {row[3]:<12} {row[4]:<15.2f}")

        cursor.close()
        connection.close()


# 7. Stock movement report
def stock_movement_report():
    connection = create_connection()
    if connection:
        cursor = connection.cursor()
        cursor.execute("SELECT * FROM stock_balance_view")
        records = cursor.fetchall()

        print("\n========== STOCK MOVEMENT REPORT ==========")
        print(f"{'ID':<6} {'Material':<22} {'Current':<12} {'Stock IN':<12} {'Stock OUT':<12}")
        print("-" * 70)

        for row in records:
            print(f"{row[0]:<6} {row[1]:<22} {row[2]:<12} {row[3]:<12} {row[4]:<12}")

        print("-" * 70)
        print(f"Total Materials: {len(records)}")

        cursor.close()
        connection.close()


# 8. Main menu
while True:
    print("\n===== MANUFACTURING INVENTORY MANAGEMENT SYSTEM =====")
    print("1. View All Materials")
    print("2. Add New Material")
    print("3. Add Stock")
    print("4. Remove Stock")
    print("5. Low Stock Report")
    print("6. Supplier Inventory Report")
    print("7. Stock Movement Report")
    print("8. Exit")

    choice = input("\nEnter your choice: ")

    if choice == "1":
        view_materials()
    elif choice == "2":
        add_material()
    elif choice == "3":
        add_stock()
    elif choice == "4":
        remove_stock()
    elif choice == "5":
        low_stock_report()
    elif choice == "6":
        supplier_report()
    elif choice == "7":
        stock_movement_report()
    elif choice == "8":
        print("Thank you for using the system!")
        break
    else:
        print("Invalid choice. Please try again.")
