import mysql.connector
from mysql.connector import Error


def get_db_connection():
    try:
        connection = mysql.connector.connect(
            host="localhost",
            user="root",
            password="tu_contraseña",
            database="tienda_lego"
        )
        if connection.is_connected():
            return connection
    except Error as e:
        print(f" Error de conexión a MySQL: {e}")
        return None