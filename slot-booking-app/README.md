# SlotBook — Python + MySQL Slot Booking App

A full-stack slot booking web application built with **Python (Flask)** and **MySQL**.

## Features
- View available slots by date
- Book a slot with name, phone, email, and service type
- View all confirmed bookings
- Cancel bookings
- Real-time slot status updates

## Tech Stack
| Layer    | Technology              |
|----------|-------------------------|
| Backend  | Python 3.10+, Flask     |
| Database | MySQL 8.0+              |
| Frontend | HTML, CSS, Vanilla JS   |
| API      | RESTful JSON API        |

## Project Structure
```
slot-booking-app/
├── app.py               # Flask backend & REST API
├── schema.sql           # MySQL schema + seed data
├── requirements.txt     # Python dependencies
├── .env.example         # Environment variable template
└── templates/
    └── index.html       # Frontend UI
```

## Setup & Run

### 1. Clone the repository
```bash
git clone https://github.com/YOUR_USERNAME/slot-booking-app.git
cd slot-booking-app
```

### 2. Create a virtual environment
```bash
python -m venv venv
source venv/bin/activate      # Windows: venv\Scripts\activate
```

### 3. Install dependencies
```bash
pip install -r requirements.txt
```

### 4. Set up MySQL database
```bash
mysql -u root -p < schema.sql
```

### 5. Configure environment variables
```bash
cp .env.example .env
# Edit .env and set your MySQL password
```

### 6. Run the app
```bash
python app.py
```

Visit **http://localhost:5000** in your browser.

## API Endpoints

| Method | Endpoint             | Description               |
|--------|----------------------|---------------------------|
| GET    | `/api/slots`         | Get all slots             |
| GET    | `/api/slots?date=X`  | Get slots for a date      |
| POST   | `/api/book`          | Book a slot               |
| DELETE | `/api/cancel/<id>`   | Cancel a booking          |
| GET    | `/api/bookings`      | Get all booked slots      |

### Book a slot — request body
```json
{
  "slot_id": 1,
  "name": "Arjun Sharma",
  "phone": "+91 98765 43210",
  "email": "arjun@email.com",
  "service_type": "Consultation"
}
```

## Screenshots
The app provides a clean, responsive interface with:
- Date navigation pills
- Color-coded slot grid (green = available, muted = booked)
- Inline booking form
- Bookings management panel

---
Built as a task submission for Blueapplecloud Technologies Pvt. Ltd.
