# CSC584-Individual-Assignment-2-PersonalProfile
Personal Profile Application using Java Servlet, JSP, JavaBean, JDBC and Apache Derby with MVC architecture.

## Student Information
- **Name:** Nur Nadia Zulaikha Binti Razuin
- **Student ID:** 2026119453
- **Class:** CS2404C

## 1. Project Description
The Personal Profile Application is a web-based application developed as a continuation of Individual Assignment 1. The application allows students to submit, view and manage their personal information.

The application uses Java Servlets, JavaServer Pages (JSP), JavaBean and Java Database Connectivity (JDBC) to store and retrieve student profiles from an Apache Derby database.

The application also follows the Model-View-Controller (MVC) architecture to separate data, user interface and application logic.

## 2. System Features

### Main Features
- Submit student personal information through an HTML form.
- Store student profiles in an Apache Derby database.
- Display submitted personal information.
- View all student profiles stored in the database.
- Validate required fields and input character lengths.

### Additional Features
- **Search Profile:** Search student profiles by Student ID or Name.
- **Edit Profile:** Update existing student information.
- **Delete Profile:** Delete a selected student profile with confirmation.
- **Filter Profiles:** Filter student profiles by Programme or Hobbies.

## 3. Technologies Used
_______________________________________________________________________________
| Technology             | Purpose                                            |
|------------------------|----------------------------------------------------|
| HTML                   | Create the input form and page structure           |
| CSS                    | Design and style the user interface                |
| Java Servlet           | Process user requests and manage application logic |
| JSP                    | Display student profile information                |
| JavaBean               | Store student profile information as Java objects  |
| JSTL                   | Display and manage dynamic content in JSP pages    |
| JDBC                   | Connect the application to the database            |
| Apache Derby           | Store and manage student records                   |
| GlassFish Server 4.1.1 | Deploy and run the web application                 |
| NetBeans IDE           | Develop and manage the project                     |

## 4. MVC Architecture
The application follows the Model-View-Controller (MVC) architecture.

### Model
- `ProfileBean.java` - Stores student profile information using private attributes, constructors, getter methods and setter methods.
- `DBConnection.java` - Establishes a connection to the Apache Derby database.

### View
- `index.html` - Displays the personal profile submission form.
- `profile.jsp` - Displays the submitted student profile.
- `viewProfiles.jsp` - Displays all student profiles with search and filter features.
- `editProfile.jsp` - Displays the form for updating student information.
- `deleteProfile.jsp` - Displays the confirmation page before deleting a student profile.
- `style.css` - Provides consistent styling across the application.

### Controller
- `ProfileServlet.java` - Processes submitted student information and inserts it into the database.
- `ViewProfileServlet.java` - Retrieves, searches and filters student profiles.
- `EditProfileServlet.java` - Retrieves the selected student profile for editing.
- `UpdateProfileServlet.java` - Updates existing student information in the database.
- `DeleteProfileServlet.java` - Deletes the selected student profile from the database.

## 5. Database Structure
- **Database Management System:** Apache Derby
- **Database Name:** StudentProfilesDB
- **Table Name:** Profile
 ___________________________________________
| Column Name  | Data Type    | Constraint  |
|--------------|--------------|-------------|
| studentID    | VARCHAR(20)  | Primary Key |
| name         | VARCHAR(100) | -           |
| programme    | VARCHAR(100) | -           |
| email        | VARCHAR(100) | -           |
| hobbies      | VARCHAR(255) | -           |
| introduction | VARCHAR(500) | -           |
---------------------------------------------
The `database.sql` file contains the SQL statements required to create the Profile table and insert six fictional sample student records.

## 6. Installation and Setup Instructions

### Requirements
- NetBeans IDE
- Java Development Kit (JDK 8)
- GlassFish Server 4.1.1
- Apache Derby (Java DB)
- Java DB Driver (derbyclient.jar)

### Steps to Run the Application
1. Download or clone this GitHub repository.
2. Open the PersonalProfileApp_2 project in NetBeans.
3. Start the Apache Derby database server.
4. Create a database named `StudentProfilesDB`.
5. Set the database username = "app" and password = "app" to match the configuration in `DBConnection.java`.
6. Connect to the database and execute the `database.sql` file using the APP schema.
7. Ensure the Java DB Driver library is added to the project.
8. Configure GlassFish Server 4.1.1 as the application server.
9. Clean and Build the project.
10. Run the project.

## 7. System Screenshots
### 7.1 Personal Profile Form
<img width="1082" height="1078" alt="Screenshot 2026-12-04 194724" src="https://github.com/user-attachments/assets/c2c787d1-7586-4a83-8b10-c4911ae7cd8a" />

### 7.2 Submitted Student Profile
<img width="953" height="1078" alt="Screenshot 2026-12-04 202652" src="https://github.com/user-attachments/assets/22853f6d-c97a-42c1-bf4d-8c457a3e9eac" />


### 7.3 View All Student Profiles
<img width="1728" height="1077" alt="Screenshot 2026-12-04 183943" src="https://github.com/user-attachments/assets/02396d82-1b62-41cd-b79d-a62568ea0cea" />

### 7.4 Search by Student ID
<img width="1831" height="907" alt="Screenshot 2026-12-04 185129" src="https://github.com/user-attachments/assets/cfc84991-374e-4672-8bcf-025393be3062" />

### 7.5 Search by Name
<img width="1833" height="940" alt="Screenshot 2026-12-04 185047" src="https://github.com/user-attachments/assets/bd7e68c0-36cf-4bd6-b727-f115670b8cd7" />

### 7.6 Filter by Programme
<img width="1830" height="1078" alt="Screenshot 2026-12-04 185212" src="https://github.com/user-attachments/assets/53aa5997-5232-4834-b765-9fb9fc3f6444" />

### 7.7 Filter by Hobbies
<img width="1746" height="1076" alt="Screenshot 2026-12-04 185319" src="https://github.com/user-attachments/assets/e7fc92ea-94d9-46ba-9f4f-1fd7885f2d11" />

### 7.8 Edit Student Profile
<img width="1837" height="1078" alt="Screenshot 2026-12-04 185609" src="https://github.com/user-attachments/assets/aa3d0167-4fd9-4775-9728-b92e851e078c" />

<img width="1536" height="142" alt="image" src="https://github.com/user-attachments/assets/18d539c9-c40e-4873-9bf1-2cb6e0c12144" />

### 7.9 Updated Student Profile (Added "Reading" in hobbies)
<img width="1827" height="1076" alt="Screenshot 2026-12-04 185625" src="https://github.com/user-attachments/assets/f47964b4-0d10-4afd-9451-f3cd4811f33c" />

<img width="1832" height="171" alt="Screenshot 2026-12-04 185638" src="https://github.com/user-attachments/assets/1fb2c37c-22b8-4385-92b1-21a5f79c1c2c" />

### 7.10 Delete Student Profile Confirmation
<img width="1833" height="896" alt="Screenshot 2026-12-04 185706" src="https://github.com/user-attachments/assets/3f1f0642-0b19-4e1c-bc96-5532a7fd5798" />

### 7.11 Student Profile After Deletion
<img width="1836" height="1078" alt="Screenshot 2026-12-04 185719" src="https://github.com/user-attachments/assets/a522caca-059c-42a7-ac9e-ca32dd07394d" />

<img width="1832" height="851" alt="Screenshot 2026-12-04 185740" src="https://github.com/user-attachments/assets/402991c6-2321-4a4a-a52b-b7521026a6a9" />
