# CSC584_Individual_Assignment_2
- **Student Name:** Mohamad Khairul Zainal Bin Johnny Foo Tau Fen @ Mohd Zain
- **Student ID:** 2026118327

# Student Profile Management Web Application

A Java EE web application built using the MVC (Model-View-Controller) architecture with Java Servlets, JavaBeans, JDBC, JavaDB (Apache Derby), JSP, HTML, and CSS. The application allows users to input personal and academic details via a web form, persists the records into a relational database, and supports viewing, searching, and deleting student profiles.

---

## Features

- **Profile Input Form (`index.html`):** Collects six key details from the user via an HTTP `POST` request:
  - Student ID (Primary Key)
  - Full Name
  - Programme
  - Email Address
  - Hobbies
  - Short Self-Introduction
- **JavaBean Model (`ProfileBean.java`):** Encapsulates student profile attributes using standard private fields, a no-argument constructor, and public getters and setters.
- **Database Controller (`ProfileServlet.java`):**
  - Handles HTTP `POST` requests to populate a `ProfileBean` and insert records into `StudentProfilesDB` using JDBC `PreparedStatement`.
  - Handles HTTP `GET` requests to retrieve records (`SELECT`), filter profiles (`LIKE`), and remove records (`DELETE`) before forwarding data to the view.
- **Profile Confirmation View (`profile.jsp`):** Dynamically displays the newly saved profile using Expression Language (EL) with navigation links to add another profile or view all records.
- **All Profiles & Management View (`viewProfiles.jsp`):** Displays all stored profiles from JavaDB in a structured table using JSTL (`<c:forEach>`), equipped with:
  - **Search Profile:** Case-insensitive search bar to filter records by Student ID or Name.
  - **Delete Profile:** One-click row deletion with confirmation prompt.

---

## Technologies Used

- **Backend:** Java, Java Servlet API, JavaServer Pages (JSP), JSTL, JDBC
- **Database:** JavaDB (Apache Derby)
- **Frontend:** HTML5, CSS3
- **IDE:** Apache NetBeans
- **Application Server:** GlassFish

---

## Database Setup

1. Open Apache NetBeans and navigate to the **Services** tab.
2. Expand **Databases**, right-click **Java DB**, and select **Start Server**.
3. Create a database named **`StudentProfilesDB`** (Username: `app`, Password: `app`).
4. Connect to `StudentProfilesDB`, open the SQL Editor, and execute the provided **`database.sql`** script to create the `Profile` table.

---

## How to Run the Project

1. **Clone or Download the Repository:**
   ```bash
   git clone [https://github.com/KaiTheHooman/CSC584_Individual_Assignment_2.git](https://github.com/KaiTheHooman/CSC584_Individual_Assignment_2.git)

---

## Project Screenshots

### 1. Profile Input Form (`index.html`)
![Input Form](screenshots/index.png)

### 2. Saved Profile Confirmation (`profile.jsp`)
![Saved Profile](screenshots/profile.png)

### 3. View All Profiles, Search & Delete (`viewProfiles.jsp`)
![View Profiles](screenshots/viewProfiles.png)