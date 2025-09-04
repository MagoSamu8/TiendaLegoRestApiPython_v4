from flask import Flask, jsonify
from database.db_connection import get_db_connection

app = Flask(__name__)


@app.route('/')
def home():
    return "API de la Tienda Lego funcionando 🚀"


@app.route('/categorias')
def get_categorias():
    conn = get_db_connection()
    if conn is None:
        return jsonify({"error": "No se pudo conectar a la base de datos"}), 500

    try:
        cursor = conn.cursor()
        cursor.execute("SELECT id, nombre FROM categorias")
        rows = cursor.fetchall()
    finally:
        cursor.close()
        conn.close()

    categorias = [{"id": row[0], "nombre": row[1]} for row in rows]
    return jsonify(categorias)

if __name__ == "__main__":
    print("Rutas disponibles:")
    for rule in app.url_map.iter_rules():
        print(rule)
    app.run(debug=True)
