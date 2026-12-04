<%-- 
    Document   : deleteProfile
    Created on : Dec 2, 2026, 10:53:33 PM
    Author     : nurna
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>

<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Delete Student Profile</title>
        <link rel="stylesheet" href="style.css">
    </head>
    <body>

        <div class="container">

            <%-- Page heading and description --%>
            <header class="header">
                <h1>Delete Student Profile</h1>
                <p>Are you sure you want to delete this student profile?</p>
            </header>

            <%-- Check whether a student has been selected --%>
            <c:choose>
                <c:when test="${empty param.studentID}">
                    <p>No student profile selected.</p>

                    <a href="ViewProfileServlet" class="back-btn-full">
                        Back to Profiles
                    </a>
                </c:when>

                <c:otherwise>

                    <%-- Display the selected student information --%>
                    <div class="delete-details">

                        <p><strong>Student ID:</strong>
                            <c:out value="${param.studentID}"/>
                        </p>

                        <p><strong>Name:</strong>
                            <c:out value="${param.name}"/>
                        </p>

                    </div>

                    <%-- Display a deletion warning --%>
                    <p class="delete-warning">
                        This action cannot be undone.
                    </p>

                    <%-- Confirm the deletion --%>
                    <form action="DeleteProfileServlet" method="post">

                        <input type="hidden" name="studentID"
                               value="<c:out value='${param.studentID}'/>">

                        <button type="submit" class="confirm-delete-btn">
                            Yes, Delete
                        </button>

                    </form>

                    <%-- Cancel deletion and return to the profile list --%>
                    <a href="ViewProfileServlet" class="back-btn-full">
                        Cancel
                    </a>

                </c:otherwise>
            </c:choose>

        </div>

    </body>
</html>