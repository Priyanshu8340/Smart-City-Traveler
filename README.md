# Smart City Traveler

Smart City Traveler is a web-based travel booking application developed using Advance Java.
It helps users search for travel options, select an option, make a booking,
and complete payment through a payment window.

## Features

- **Sign Up / Login** - Create a new account or log in with existing credentials
- **Update Profile and Password** - Edit profile details and change password
- **Search for Options** - Search for available travel options
- **Select Option** - View results and select the preferred travel option
- **Booking** - Book the selected option
- **Payment Window** - Complete payment for the booking
- **Logout** - Securely log out from the account

## How It Works

1. Sign up or log in to your account
2. Search for travel options
3. Select your preferred option from the results
4. Confirm your booking
5. Complete payment from the payment window
6. Booking success message is shown

## Tech Stack

- **Frontend:** HTML, CSS, JSP
- **Backend:** Java, Servlets (Advance Java)
- **Database:** MySQL
- **Server:** Apache Tomcat
- **IDE:** Eclipse

## Project Structure

```
src/main/
├── java/com/traveler/
│   ├── dao/
│   │   ├── BookingDAO.java
│   │   ├── DBConnection.java
│   │   ├── TravelDAO.java
│   │   └── UserDAO.java
│   └── servlet/
│       ├── BookServlet.java
│       ├── LoginServlet.java
│       ├── LogoutServlet.java
│       ├── PaymentServlet.java
│       ├── RegisterServlet.java
│       ├── SearchServlet.java
│       └── UpdateProfileServlet.java
└── webapp/
    ├── booking.jsp
    ├── dashboard.jsp
    ├── index.jsp
    ├── login.jsp
    ├── payment.jsp
    ├── profile.jsp
    ├── register.jsp
    ├── results.jsp
    ├── search.jsp
    ├── style.css
    └── success.jsp
```

## How to Run

1. Clone this repository
2. Import the project into Eclipse
3. Create a MySQL database and update the credentials in `DBConnection.java`
4. Configure Apache Tomcat server in Eclipse
5. Run the project on the server

## Author

**Priyanshu**
- GitHub: [@Priyanshu8340](https://github.com/Priyanshu8340)
