# Karting App

Small web app for a karting track. Drivers can register, check their lap times
and take a photo with their webcam. Built as a class project during my ASIR
vocational degree (2024). The interface is in Spanish.

| Home | Registration |
|---|---|
| ![Home page](docs/home.png) | ![Registration form](docs/register.png) |

## Features

- Driver registration stored in MySQL/MariaDB
- Lap time lookup by national ID (DNI)
- Webcam photo captured in the browser, uploaded and linked to the driver

**Stack:** Node.js, Express, Multer, MySQL/MariaDB, HTML and CSS

## Run it locally

You need Node.js and a MariaDB server (XAMPP works).

```bash
git clone https://github.com/jcarlos03/karting-app.git
cd karting-app
npm install
mysql -u root < schema.sql
npm start
```

In PowerShell, load the schema with `cmd /c "mysql -u root < schema.sql"`.

Then open http://localhost:3000. The app connects to `localhost` as `root` with
no password; change the connection settings in `server.js` if yours differ.

Lap times are read-only in the app. After registering a driver, add one by hand:

```sql
INSERT INTO karting.tiempos (dni, tiempo) VALUES ('YOUR_DNI', '00:58.421');
```

## Known limitations

This is a learning project, not meant for production:

- Lap times are looked up by DNI alone, without a password, so anyone who knows
  a DNI can see that driver's times.
- Uploads have no size limit and their content is not checked.
- Forms have no CSRF protection or rate limiting.
- Database credentials are hardcoded for local use.
