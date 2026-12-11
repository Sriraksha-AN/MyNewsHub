# AN SRIRAKSHA
# 24UG00494

# My NewsHub - Midsem Project

## About
My NewsHub is a simple news website developed using only PHP, HTML and MySQL (PDO).

## Technologies Used
- HTML
- PHP
- MySQL
- XAMPP
- PDO

## Features
1. Display latest news articles.
2. View individual articles.
3. Browse news categories (Politics, Sports, Technology, Entertainment, Business, Science).
4. Search for articles.
5. User registration and login.
6. User logout.
7. Admin dashboard.
8. Add, edit and delete articles with image upload.
9. PHP form handling and server-side validation.

## Database Setup
1. Start Apache and MySQL in XAMPP.
2. Open http://localhost/phpmyadmin
3. Import the `mynewshub.sql` file.
4. Check `db.php` (configured for `mynewshub`, user `root`, empty password).
5. To create an admin user: register via `register.php`, then change that user's `role` from `user` to `admin` in phpMyAdmin (`users` table).

## Run the Project
Copy this folder into `C:\xampp\htdocs\MyNewsHub\` and open:

http://localhost/MyNewsHub/
