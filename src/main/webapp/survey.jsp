<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>
<html>
    <head>
        <meta charset="utf-8">
        <title>Murach's Java Servlets and JSP</title>
        <link rel="stylesheet" href="styles/main.css" type="text/css"/>
    </head>
    <body>
        <h1>Thanks for taking our survey!</h1>

        <p>Here is the information that you entered:</p>

        <label>Email:</label>
        <span>${user.email}</span><br>

        <label>First Name:</label>
        <span>${user.firstName}</span><br>

        <label>Last Name:</label>
        <span>${user.lastName}</span><br>

        <label>Date of Birth:</label>
        <span>${user.birthDate}</span><br>

        <label>Heard From:</label>
        <span>${survey.heardFrom}</span><br>

        <label>Updates:</label>
        <span>${survey.wantsUpdates}</span><br>

        <label>Announcements:</label>
        <span>${survey.emailAnnouncements}</span><br>

        <%-- Bước 8: Chỉ render dòng Contact Via nếu người dùng muốn nhận updates --%>
        <c:if test="${survey.wantsUpdates == 'Yes'}">
            <label>Contact Via:</label>
            <span>${survey.contactVia}</span><br>
        </c:if>

        <p>To enter another survey, click on the Back 
        button in your browser or the Return button shown 
        below.</p>

        <form action="survey" method="post">
            <input type="hidden" name="action" value="join">
            <input type="submit" value="Return" id="submit">
        </form>
    </body>
</html>