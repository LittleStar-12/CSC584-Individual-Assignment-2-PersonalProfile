<%-- 
    Document   : viewProfiles
    Created on : Dec 1, 2026, 10:34:37 PM
    Author     : nurna
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>

<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>View All Profiles</title>
        <link rel="stylesheet" href="style.css">
    </head>
    <body>
        <div class="container profiles-container">

            <%-- Page heading and description --%>
            <header class="header">
                <h1>All Student Profiles</h1>
                <p>Here are all the student profiles stored in the database.</p>
            </header>

            <%-- Search form to search profiles by Student ID or Name --%>
            <form action="ViewProfileServlet" method="get" class="search-form">

                <%-- Search input and retain the entered keyword --%>
                <input type="text" name="search"
                       placeholder="Search by Student ID or Name"
                       value="<c:out value='${param.search}'/>">

                <%-- Submit the search request --%>
                <button type="submit">Search</button>

                <%-- Reset the search and display all profiles --%>
                <a href="ViewProfileServlet" class="reset-btn">Reset</a>
            </form>


            <%-- Filter profiles by Programme or Hobbies --%>
            <form action="ViewProfileServlet" method="get" class="filter-form">

                <%-- Select the filter category --%>
                <select name="filterBy" required>

                    <option value="">Filter By</option>

                    <option value="programme"
                            ${param.filterBy eq 'programme' ? 'selected' : ''}>
                        Programme
                    </option>

                    <option value="hobbies"
                            ${param.filterBy eq 'hobbies' ? 'selected' : ''}>
                        Hobbies
                    </option>

                </select>

                <%-- Enter the filter keyword --%>
                <input type="text" name="filterValue"
                       placeholder="Enter filter keyword"
                       value="<c:out value='${param.filterValue}'/>"
                       required>

                <%-- Submit the filter request --%>
                <button type="submit">Filter</button>

                <%-- Reset the filter --%>
                <a href="ViewProfileServlet" class="reset-btn">Reset</a>

            </form>

            <%-- Check whether the profile list is empty --%>
            <c:choose>
                <c:when test="${empty profiles}">
                    <p>No student profiles found.</p>
                </c:when>

                <%-- Display the table if student profiles exist --%>
                <c:otherwise>
                    <div class="table-wrapper">
                        <table class="profiles-table">

                            <%-- Table column headings --%>
                            <thead>
                                <tr>
                                    <th>Student ID</th>
                                    <th>Name</th>
                                    <th>Programme</th>
                                    <th>Email</th>
                                    <th>Hobbies</th>
                                    <th>Introduction</th>
                                    <th>Action</th>
                                </tr>
                            </thead>

                            <tbody>
                                <%-- Loop through all profiles received from the Servlet --%>
                                <c:forEach var="profile" items="${profiles}">
                                    <tr>
                                        <%-- Display student profile information --%>
                                        <td><c:out value="${profile.studentID}"/></td>
                                        <td><c:out value="${profile.name}"/></td>
                                        <td><c:out value="${profile.programme}"/></td>
                                        <td><c:out value="${profile.email}"/></td>
                                        <td><c:out value="${profile.hobbies}"/></td>
                                        <td><c:out value="${profile.introduction}"/></td>

                                        <%-- Edit action for the selected student profile --%>
                                        <td>
                                            <%-- Generate the Edit URL with the selected Student ID --%>
                                            <c:url var="editURL" value="EditProfileServlet">
                                                <c:param name="studentID" value="${profile.studentID}"/>
                                            </c:url>

                                            <%-- Open the Edit Profile Servlet --%>
                                            <a href="${editURL}" class="edit-btn">Edit</a>

                                            <%-- Open the delete confirmation page --%>
                                            <form action="deleteProfile.jsp" method="post" class="delete-form">

                                                <input type="hidden" name="studentID"
                                                       value="<c:out value='${profile.studentID}'/>">

                                                <input type="hidden" name="name"
                                                       value="<c:out value='${profile.name}'/>">

                                                <button type="submit" class="delete-btn">Delete</button>

                                            </form>
                                        </td>
                                    </tr>
                                </c:forEach>
                            </tbody>
                        </table>
                    </div>
                </c:otherwise>
            </c:choose>

            <%-- Return to the profile submission form --%>
            <a href="index.html" class="back-btn-full">Back to Form</a>
            
            <%-- View all student profiles stored in the database --%>
            <a href="ViewProfileServlet" class="back-btn-full">View All Profiles</a>
        </div>

    </body>
</html>
