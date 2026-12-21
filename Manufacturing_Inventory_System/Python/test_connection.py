from db_connection import create_connection

connection = create_connection()

if connection:
    print("Connection test passed!")
    connection.close()
    print("Database connection closed.")