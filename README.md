# Adventure Trip & Trek Management System

A Flask-based web dashboard for managing adventure trips, destinations, guides, vehicles, activities, users, bookings, and payments. The application uses **Python, Flask, SQLite, HTML, and CSS**.

## Quick start (Windows 10/11)

The project includes automatic Windows setup and run scripts. **You do not need to install Python, create a virtual environment, or install Flask manually.**

1. Extract the ZIP file.
2. Open `Adventure-Trek-Management/backend/`.
3. Double-click **`setup.bat`** and wait until it says setup completed.
4. Double-click **`run.bat`** to start the application.
5. Open **http://127.0.0.1:5000** in your browser.

`run.bat` also calls `setup.bat` automatically if the project's virtual environment is missing. An internet connection is required for the first setup if Python or project packages need to be downloaded.

## What setup.bat installs automatically

- **Python 3.13.17 (64-bit):** If a suitable Python 3.13 installation is not already available, the script downloads the official installer from python.org and installs it silently under `D:\AI\Python\Python313`.
- **Project virtual environment:** Creates `backend\.venv` using the detected Python installation.
- **pip:** Upgrades pip inside the project virtual environment.
- **Project dependencies:** Installs everything listed in `backend\requirements.txt` (currently Flask) into that virtual environment.

No administrator permission is normally required. The setup script does not install unrelated developer tools; it installs Python and the dependencies this project actually requires. SQLite is included with Python, so a separate database server is not needed.

## Storage locations

The setup keeps Python and supporting cache/temp data on `D:` where possible:

- Python (if downloaded): `D:\AI\Python\Python313`
- pip download cache: `D:\AI\Cache\AdventureTrek\pip`
- setup configuration: `D:\AI\Config\AdventureTrek`
- temporary files and Python bytecode cache: `D:\AI\Temp\AdventureTrek`
- project virtual environment: `backend\.venv` (inside the extracted project)

If Python 3.13 is already installed elsewhere, the script can use that existing installation rather than downloading another copy. The project packages still go into the project's `.venv`.

## Running and stopping

Keep the command window open while using the application. Press `Ctrl + C` in that window to stop the Flask development server.

You can also run the scripts from Command Prompt or PowerShell opened in the `backend` folder:

```bat
setup.bat
run.bat
```

## Project structure

```text
Adventure-Trek-Management/
├── backend/
│   ├── app.py
│   ├── database.py
│   ├── requirements.txt
│   ├── setup.bat
│   ├── run.bat
│   ├── templates/
│   ├── static/
│   ├── .venv/                 # created by setup.bat; not included in ZIP
│   └── adventure_trek.db      # created automatically on first run
├── database/
│   ├── mssql/                 # SQL Server reference scripts
│   └── sqlite/                # SQLite schema reference
└── README.md
```

## Database

The application uses SQLite through Python's built-in `sqlite3` module; no separate database server or driver is required. On first launch, `database.py` creates `backend/adventure_trek.db`, creates the tables, and inserts sample data if the users table is empty.

To reset the app to its initial sample data, stop the server and delete `backend/adventure_trek.db`. This permanently removes records stored in that database, so back it up first if needed.

## Troubleshooting

- **Python download fails:** Check the internet connection, firewall, or proxy, then rerun `setup.bat`. The script downloads Python from the official python.org domain.
- **Package installation fails:** Check the internet connection and rerun `setup.bat`.
- **Port 5000 is already in use:** Close the other application using that port before running the project.
- **Application does not start:** Run `setup.bat` first and read any error shown in the terminal.

The Flask development server is intended for local development, not public production hosting. The included SQL Server scripts are reference files; the current Flask application uses SQLite.

## Contributors

1. **Yousuf Abdullah**
2. **Nihad Islam**

## License

MIT — feel free to use this for learning or as a starting point.


## User and Admin Access

The application now provides separate Admin and Traveler (Customer) access. Open the application and use the sign-in page. New travelers can create an account using **Create an account**; public registration always creates a customer account.

### Demo Admin Login
- Email: `admin@trek.com`
- Password: `Admin@12345`

Legacy demo customer accounts (if present) use `User@12345`; users can also register with their own email.

### Traveler Features
- View upcoming trips and available seats
- Submit a booking request with a seat quantity
- View their own bookings and booking status

### Admin Features
- Access the admin dashboard and data-management pages
- Manage trips, destinations, guides, vehicles, activities, users, bookings and payments
- Customer accounts cannot access admin management URLs

Passwords for newly registered accounts are stored as secure password hashes. Change the Flask `app.secret_key` before deploying this application publicly.
