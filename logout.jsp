<link rel="stylesheet" type="text/css" href="styles.css">
<html>
<head>
    <title>Logout</title>
</head>
<body>
    <h1>You have been logged out!</h1>
    <%
    HttpSession userSession = request.getSession(false); // Get the existing session, if any
    if (session != null) {
        session.invalidate(); // Invalidate the session
    }
    response.sendRedirect("login.jsp"); // Redirect to the login page
%>
    <a href="login.jsp">Login Again</a>
</body>
</html>
