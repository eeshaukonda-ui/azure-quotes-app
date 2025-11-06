from flask import Flask, jsonify
import pyodbc, os, random

app = Flask(__name__)

server = os.getenv('DB_SERVER')
database = os.getenv('DB_NAME')
username = os.getenv('DB_USER')
password = os.getenv('DB_PASS')

@app.route('/')
def get_quote():
    try:
        conn = pyodbc.connect(
            f'DRIVER={{ODBC Driver 18 for SQL Server}};SERVER={server};DATABASE={database};UID={username};PWD={password}'
        )
        cursor = conn.cursor()
        cursor.execute("SELECT quote FROM Quotes")
        quotes = [row[0] for row in cursor.fetchall()]
        random_quote = random.choice(quotes)
        return jsonify({"quote": random_quote})
    except Exception as e:
        return jsonify({"error": str(e)})

if __name__ == '__main__':
    app.run(host='0.0.0.0', port=8080)
