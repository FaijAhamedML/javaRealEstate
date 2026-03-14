# Real Estate Property Listing Portal — Plain Java Conversion

Converted from PHP to **Plain Java (Servlet + JSP)** with no framework dependency.

---

## PHP → Java Mapping

| Original PHP File / Folder     | Java Equivalent                                      |
|---------------------------------|------------------------------------------------------|
| `config/db.php`                 | `util/DBConnection.java`                             |
| `auth/login.php`                | `servlet/LoginServlet.java` + `service/AuthService`  |
| `auth/register.php`             | `servlet/RegisterServlet.java`                       |
| `auth/logout.php`               | `servlet/LogoutServlet.java`                         |
| `index.php`                     | `servlet/IndexServlet.java`                          |
| `service.php`                   | `servlet/PropertyServlet.java`                       |
| `booking.php`                   | `servlet/BookingServlet.java`                        |
| `booking-table.php`             | `servlet/AdminBookingServlet.java`                   |
| `contact.php`                   | `servlet/ContactServlet.java`                        |
| `admin-panel/`                  | `servlet/AdminDashboard/Property/Booking/UserServlet`|
| `SQL_FILE/`                     | `real_estate_db.sql`                                 |
| PHP `$_SESSION`                 | `HttpSession` + `session.setAttribute()`             |
| PHP `password_hash/verify`      | `util/PasswordUtil.java` (SHA-256 + salt)            |
| PHP PDO / mysqli                | `java.sql` JDBC + `util/DBConnection.java`           |

---

## Project Structure

```
RealEstatePortal/
├── real_estate_db.sql                    ← Run this first
├── WebContent/
│   └── WEB-INF/
│       ├── web.xml                       ← Servlet mappings
│       └── views/
│           ├── index.jsp
│           ├── properties.jsp
│           ├── property-detail.jsp
│           ├── booking.jsp
│           ├── contact.jsp
│           ├── login.jsp
│           ├── register.jsp
│           ├── 404.jsp
│           └── admin/
│               ├── dashboard.jsp
│               ├── properties.jsp
│               ├── property-form.jsp
│               ├── bookings.jsp
│               └── users.jsp
└── src/com/realestate/
    ├── model/
    │   ├── Property.java
    │   ├── User.java
    │   ├── Booking.java
    │   └── Contact.java
    ├── util/
    │   ├── DBConnection.java
    │   └── PasswordUtil.java
    ├── dao/
    │   ├── PropertyDAO.java
    │   ├── UserDAO.java
    │   ├── BookingDAO.java
    │   └── ContactDAO.java
    ├── service/
    │   ├── PropertyService.java
    │   ├── AuthService.java
    │   └── BookingService.java
    └── servlet/
        ├── IndexServlet.java
        ├── PropertyServlet.java
        ├── BookingServlet.java
        ├── ContactServlet.java
        ├── LoginServlet.java
        ├── RegisterServlet.java
        ├── LogoutServlet.java
        ├── AdminDashboardServlet.java
        ├── AdminPropertyServlet.java
        ├── AdminBookingServlet.java
        └── AdminUserServlet.java
```

---

## URL Routes

| URL                        | Method | Description                     |
|----------------------------|--------|---------------------------------|
| `/`  or  `/home`           | GET    | Homepage with featured listings |
| `/properties`              | GET    | All available listings          |
| `/properties?keyword=&...` | GET    | Search/filter listings          |
| `/properties/detail?id=X`  | GET    | Single property detail          |
| `/booking?propertyId=X`    | GET    | Booking form                    |
| `/booking`                 | POST   | Submit booking request          |
| `/contact`                 | GET    | Contact page                    |
| `/contact`                 | POST   | Submit contact message          |
| `/login`                   | GET    | Login form                      |
| `/login`                   | POST   | Authenticate                    |
| `/register`                | GET    | Register form                   |
| `/register`                | POST   | Create account                  |
| `/logout`                  | GET    | Destroy session                 |
| `/admin/dashboard`         | GET    | Admin dashboard with stats      |
| `/admin/properties`        | GET    | Manage all properties           |
| `/admin/properties`        | POST   | Add / Edit / Delete property    |
| `/admin/bookings`          | GET    | View all booking requests       |
| `/admin/bookings`          | POST   | Update / Delete booking         |
| `/admin/users`             | GET    | View all users                  |
| `/admin/users`             | POST   | Delete user / change role       |

---

## Setup Instructions

### 1. Database
```bash
mysql -u root -p < real_estate_db.sql
```

### 2. Configure DB credentials
Edit `src/com/realestate/util/DBConnection.java`:
```java
private static final String DATABASE = "real_estate_db";
private static final String USER     = "root";
private static final String PASSWORD = "your_password";
```

### 3. Dependencies (add to classpath / lib folder)
- `mysql-connector-java-8.x.x.jar`   ← JDBC driver
- `javax.servlet-api-4.0.x.jar`      ← Servlet API (provided by Tomcat)

### 4. Deploy
- Deploy the WAR to **Apache Tomcat 9+**
- Or import as a **Dynamic Web Project** in Eclipse / IntelliJ

### 5. Reset admin password
After first deploy, run this once in a test main:
```java
System.out.println(PasswordUtil.hashPassword("Admin@1234"));
// Then: UPDATE users SET password='<output>' WHERE email='admin@realestate.com';
```

---

## Default Admin Login
- **Email:** `admin@realestate.com`
- **Password:** `Admin@1234` (after running the hash step above)
