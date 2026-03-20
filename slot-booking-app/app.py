from flask import Flask, request, jsonify, render_template
from flask_cors import CORS
import mysql.connector
from mysql.connector import Error
from datetime import datetime
import os

app = Flask(__name__)
CORS(app)

# ── Database config ──────────────────────────────────────────────────────────
DB_CONFIG = {
    "host":     os.getenv("DB_HOST", "localhost"),
    "user":     os.getenv("DB_USER", "root"),
    "password": os.getenv("DB_PASSWORD", ""),
    "database": os.getenv("DB_NAME", "slotbooking"),
}

def get_db():
    try:
        conn = mysql.connector.connect(**DB_CONFIG)
        return conn
    except Error as e:
        print(f"Database connection error: {e}")
        return None


# ── Routes ───────────────────────────────────────────────────────────────────

@app.route("/")
def index():
    return render_template("index.html")


@app.route("/api/slots", methods=["GET"])
def get_slots():
    """Return all slots, optionally filtered by date."""
    date = request.args.get("date")
    conn = get_db()
    if not conn:
        return jsonify({"error": "Database connection failed"}), 500

    cursor = conn.cursor(dictionary=True)
    try:
        if date:
            cursor.execute(
                "SELECT * FROM slots WHERE slot_date = %s ORDER BY slot_time", (date,)
            )
        else:
            cursor.execute("SELECT * FROM slots ORDER BY slot_date, slot_time")
        rows = cursor.fetchall()
        # Convert date/time to string for JSON serialisation
        for r in rows:
            r["slot_date"] = str(r["slot_date"])
            r["slot_time"] = str(r["slot_time"])
        return jsonify(rows)
    finally:
        cursor.close()
        conn.close()


@app.route("/api/book", methods=["POST"])
def book_slot():
    """Book an available slot."""
    data = request.get_json()
    required = ["slot_id", "name", "phone"]
    if not all(k in data for k in required):
        return jsonify({"error": "slot_id, name, and phone are required"}), 400

    conn = get_db()
    if not conn:
        return jsonify({"error": "Database connection failed"}), 500

    cursor = conn.cursor(dictionary=True)
    try:
        # Lock the row and check availability
        cursor.execute(
            "SELECT * FROM slots WHERE id = %s FOR UPDATE", (data["slot_id"],)
        )
        slot = cursor.fetchone()
        if not slot:
            return jsonify({"error": "Slot not found"}), 404
        if slot["status"] == "booked":
            return jsonify({"error": "Slot already booked"}), 409

        cursor.execute(
            """UPDATE slots
               SET status = 'booked', booked_by = %s, phone = %s,
                   email = %s, service_type = %s, booked_at = %s
               WHERE id = %s""",
            (
                data["name"],
                data["phone"],
                data.get("email", ""),
                data.get("service_type", "Consultation"),
                datetime.now(),
                data["slot_id"],
            ),
        )
        conn.commit()
        return jsonify({"message": "Slot booked successfully", "slot_id": data["slot_id"]}), 200
    except Error as e:
        conn.rollback()
        return jsonify({"error": str(e)}), 500
    finally:
        cursor.close()
        conn.close()


@app.route("/api/cancel/<int:slot_id>", methods=["DELETE"])
def cancel_booking(slot_id):
    """Cancel a booked slot."""
    conn = get_db()
    if not conn:
        return jsonify({"error": "Database connection failed"}), 500

    cursor = conn.cursor()
    try:
        cursor.execute("SELECT status FROM slots WHERE id = %s", (slot_id,))
        row = cursor.fetchone()
        if not row:
            return jsonify({"error": "Slot not found"}), 404
        if row[0] == "available":
            return jsonify({"error": "Slot is not booked"}), 400

        cursor.execute(
            """UPDATE slots
               SET status = 'available', booked_by = NULL, phone = NULL,
                   email = NULL, service_type = NULL, booked_at = NULL
               WHERE id = %s""",
            (slot_id,),
        )
        conn.commit()
        return jsonify({"message": "Booking cancelled successfully"}), 200
    except Error as e:
        conn.rollback()
        return jsonify({"error": str(e)}), 500
    finally:
        cursor.close()
        conn.close()


@app.route("/api/bookings", methods=["GET"])
def get_bookings():
    """Return all booked slots."""
    conn = get_db()
    if not conn:
        return jsonify({"error": "Database connection failed"}), 500

    cursor = conn.cursor(dictionary=True)
    try:
        cursor.execute(
            "SELECT * FROM slots WHERE status = 'booked' ORDER BY slot_date, slot_time"
        )
        rows = cursor.fetchall()
        for r in rows:
            r["slot_date"] = str(r["slot_date"])
            r["slot_time"] = str(r["slot_time"])
            if r.get("booked_at"):
                r["booked_at"] = str(r["booked_at"])
        return jsonify(rows)
    finally:
        cursor.close()
        conn.close()


if __name__ == "__main__":
    app.run(debug=True, port=5000)
