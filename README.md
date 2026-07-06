  # 🏨 Hotel Management System
  
  <table>
  <tr>
  <td width="180">
  <img src="static/image/logol.jpg" width="160"/>
  </td>
  
  <td width="900" align="center">
  <h1>Hotel Elite</h1>
  <h3><em>Where Elegance Meets Comfort</em></h3>
  </td>
  </tr>
  </table>
  
  <p align="center">
    <img src="https://img.shields.io/badge/FastAPI-005571?style=for-the-badge&logo=fastapi" alt="FastAPI"/> &nbsp;&nbsp;&nbsp;
    <img src="https://img.shields.io/badge/Python-3776AB?style=for-the-badge&logo=python&logoColor=white" alt="Python"/> &nbsp;&nbsp;&nbsp;
    <img src="https://img.shields.io/badge/SQLite-07405E?style=for-the-badge&logo=sqlite&logoColor=white" alt="SQLite"/> &nbsp;&nbsp;&nbsp;
    <img src="https://img.shields.io/badge/License-MIT-yellow.svg?style=for-the-badge" alt="License"/>
  </p>
  
  
  ## 📝 Project Introduction
  
  This project is a full-featured Hotel Management System designed to streamline room reservations and facility bookings. It provides a user-friendly portal for guests to browse accommodations, check current availability, and reserve stays, alongside a robust administrator panel for front-desk operators to monitor availability, manage bookings, and override reservations.
  <br><br>
  
  
  ## 📸 Screenshots
  
  A glimpse into the Hotel Elite web application interface.
  
  | Home Page | Reservation Page |
  |:---------:|:----------------:|
  | <img src="static/image/Home_page.jpeg" width="500" height="800" alt="Home Page"> | <img src="static/image/Reservation_Page.jpeg" width="500" alt="Reservation Page"> <br><br> **Gallery Page** <br><br> <img src="static/image/Gallery_page.jpeg" width="500" height="500" alt="Gallery Page"> |
  <br>
  
  
  ## 📽️ Demo
  
  Watch the complete application walkthrough, including room browsing, facility reservations, booking management, and the administration panel.
  
  🎥 [Watch the Full Video Walkthrough](https://drive.google.com/file/d/15IwxHCTyyzq6FyBfqLfPfoHU5DwWPeky/view?usp=sharing)
  <br><br>
  
  
  ## 💡 Highlights
  
  -  **FastAPI-powered backend**: Uses FastAPI routing and Jinja2 template rendering to deliver dynamic server-rendered pages.
  -  **Transaction-safe booking**: Employs ACID-compliant transactions with automatic rollback and concurrent write synchronization using `threading.Lock()`.
  -  **Admin management dashboard**: Displays reservation records and room and facility availability statistics, while allowing administrators to cancel bookings and automatically restore availability.
  
  
  ## ✨ Features
  
  ### 👤 Guest Experience
  
  -  **User Authentication**: Register, log in, and access user-specific features through session-based authentication.
  -  **Photo Gallery**: Explore a visual gallery showcasing the hotel's accommodations and dining experiences.
  -  **Room Availability**: View the current number of available rooms across **Superior, Deluxe, Club, and Suite** categories while booking.
  -  **Facility Reservations**: Reserve available amenities including **Dining, Private Theatre, Event Spaces, Spa, Swimming Pool, and Cab services**.
  -  **My Bookings Dashboard**: View reservation details, stay dates, booked facilities, and cancel reservations directly.
  
### 🛠️ Administration Panel

- **Reservation Management**: View guest details, stay dates, room reservations, and booked facilities.
- **Availability Overview**: Monitor the current number of total, booked, and available rooms and facility slots.
- **Reservation Override**: Cancel any reservation and automatically restore the associated room and facility availability.
  <br>
  
  
## 🛠️ Tech Stack

- **Backend**: Python, [FastAPI](https://fastapi.tiangolo.com/)
- **Database**: [SQLite3](https://sqlite.org/)
- **Template Engine**: [Jinja2](https://jinja.palletsprojects.com/)
- **Session Management**: Starlette SessionMiddleware
- **Frontend**: HTML5, Vanilla CSS3, JavaScript, FontAwesome Icons
  
  
  ## 📐 Architecture
  
  The application follows an **MVC-inspired architecture**, separating database operations, request handling, and user interface rendering.
  
  ```mermaid
  flowchart TD
      A[User / Admin] --> B[Web Browser]
      B --> C[FastAPI Application]
  
      C --> D[Authentication]
      C --> E[Booking Module]
      C --> F[Admin Dashboard]
  
      D --> G[Database Controller]
      E --> G
      F --> G
  
      G --> H[(SQLite Database)]
  
      C --> I[Jinja2 Templates]
      I --> J[HTML Response]
      J --> B
  ```
  
  ### MVC Components
  
  | Layer | Description |
  |-------|-------------|
  | **Model** | [`dbcontroller.py`](dbcontroller.py) manages database initialization, schema creation, queries, availability updates, seed data, concurrency locks, and transaction handling. |
  | **View** | Jinja2 templates in [`templates/`](templates/) render dynamic HTML pages using data from the controller, with CSS and JavaScript for styling and client-side interactions. |
  | **Controller** | [`app.py`](app.py) handles routing, session validation, input and date validation, availability checks, reservation logic, administrator operations, and communication between the views and database layer. |
  <br>
  
  
  
  ## 📂 Project Structure
  
  ```text
  Hotel_Management_System/
  ├── app.py                  # FastAPI routes and application logic
  ├── dbcontroller.py         # Database operations and initialization
  ├── requirements.txt        # Python dependencies
  ├── app.db.sql              # SQL script for database setup and seed data
  │
  ├── static/
  │   ├── css/                # Stylesheets
  │   ├── js/                 # JavaScript files
  │   └── image/              # Images and media
  │
  └── templates/
      ├── admin/              # Admin pages
      └── *.html              # Guest-facing pages
  ```
  <br>
  
  
  ## 🚀 Installation

Ensure you have **Python 3.8+** and **DB Browser for SQLite** installed, then follow these steps:

### 1. Clone the Repository

```bash
git clone https://github.com/Rdeepthiacharya/Hotel_Management_System.git
cd Hotel_Management_System
```

### 2. Create a Virtual Environment

```bash
python -m venv .venv
```

### 3. Activate the Virtual Environment (Windows PowerShell)

```powershell
.venv\Scripts\Activate.ps1
```

### 4. Install Dependencies

```bash
pip install -r requirements.txt
```

### 5. Set Up the SQLite Database

1. Open **DB Browser for SQLite** and import the `app.db.sql` file.
2. Save the generated database as `app.db` in the project root.

This creates the required tables and inserts the initial data for rooms, facilities, and administrators.

<br>

  
  ## 💻 Usage
  
  ### 1. Start the Development Server
  
  ```bash
  python -m uvicorn app:app --reload
  ```
  
  ### 2. Access the Application
  
  Once the server is running, open the following URLs in your browser:
  
  | Service | URL |
  |---------|-----|
  | Main Website | `http://127.0.0.1:8000/` |
  | Admin Portal | `http://127.0.0.1:8000/admin/login` |
  | Swagger UI | `http://127.0.0.1:8000/docs` |
  | ReDoc | `http://127.0.0.1:8000/redoc` |
  <br>
  
  
  ## 🔒 Transaction Safety
  
  - **Concurrency Lock:** Serializes database write operations using Python's `threading.Lock()` to reduce simultaneous write conflicts.
  - **Atomic Transactions:** Groups room availability updates, facility slot updates, and reservation creation into a single transaction, with automatic rollback if any operation fails.
  - **SQLite WAL Mode:** Uses Write-Ahead Logging (`WAL`) with `synchronous=NORMAL` to improve database concurrency and performance.
  <br>
  
  
  ## 📄 License
  
  This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.
  <br><br>
  
  
  <p align="center">
  <strong>🏨 Hotel Elite</strong> · Built with FastAPI and SQLite
</p>

