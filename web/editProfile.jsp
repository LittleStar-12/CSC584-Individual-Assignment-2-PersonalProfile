<%-- 
    Document   : editProfile
    Created on : Dec 2, 2026, 10:10:20 PM
    Author     : nurna
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>

<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Edit Student Profile</title>
        <link rel="stylesheet" href="style.css">
    </head>
    <body>

        <div class="container">

            <%-- Page heading and description --%>
            <header class="header">
                <h1>Edit Student Profile</h1>
                <p>Update your personal information below.</p>
            </header>

            <%-- Form to update the selected student profile --%>
            <form action="UpdateProfileServlet" method="post">

                <%-- Display Student ID without allowing changes --%>
                <label for="studentID">Student ID</label>
                <input type="text" id="studentID" name="studentID"
                       value="<c:out value='${profile.studentID}'/>"
                       readonly>

                <%-- Display existing student name --%>
                <label for="name">Name</label>
                <input type="text" id="name" name="name"
                       value="<c:out value='${profile.name}'/>"
                       required>

                <%-- Display existing programme --%>
                <label for="programme">Programme</label>
                <input type="text" id="programme" name="programme"
                       value="<c:out value='${profile.programme}'/>"
                       required>

                <%-- Display existing email --%>
                <label for="email">Email</label>
                <input type="email" id="email" name="email"
                       value="<c:out value='${profile.email}'/>"
                       required>

                <%-- Display existing hobbies --%>
                <label for="hobbies">Hobbies</label>
                <input type="text" id="hobbies" name="hobbies"
                       value="<c:out value='${profile.hobbies}'/>"
                       required>

                <%-- Display existing introduction --%>
                <label for="introduction">Introduction</label>
                <textarea id="introduction" name="introduction"
                          rows="5" required><c:out value="${profile.introduction}"/></textarea>

                <%-- Submit the updated student information --%>
                <button type="submit">Update Profile</button>

            </form>

            <%-- Cancel editing and return to the profile list --%>
            <a href="ViewProfileServlet" class="back-btn-full">Cancel</a>

        </div>

    </body>
</html>
