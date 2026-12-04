<%-- 
    Document   : profile
    Created on : Nov 11, 2026, 10:42:20 AM
    Author     : User
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Profile Details</title>
    <style>
/*        body { font-family: Arial, sans-serif; background-color: #eef2f3; margin: 40px; }
        .card { max-width: 550px; background: white; border-radius: 10px; padding: 25px; box-shadow: 0 4px 8px rgba(0,0,0,0.1); margin: 0 auto; }
        h2 { color: #007bff; border-bottom: 2px solid #007bff; padding-bottom: 10px; }
        .row { margin-bottom: 12px; }
        .label { font-weight: bold; color: #555; }
        .value { color: #222; }
        .bio-box { background: #f9f9f9; padding: 12px; border-left: 4px solid #007bff; margin-top: 5px; }
        .btn-back { display: inline-block; margin-top: 15px; text-decoration: none; background-color: #6c757d; color: white; padding: 8px 15px; border-radius: 4px; }
        .btn-back:hover { background-color: #5a6268; }*/
    </style>
</head>
<body>
    <div class="card">
        <h2>User Profile Summary</h2>
        <div class="row"><span class="label">Name:</span> <span class="value"><%= request.getAttribute("name") %></span></div>
        <div class="row"><span class="label">Student ID:</span> <span class="value"><%= request.getAttribute("studentId") %></span></div>
        <div class="row"><span class="label">Programme:</span> <span class="value"><%= request.getAttribute("programme") %></span></div>
        <div class="row"><span class="label">Email:</span> <span class="value"><%= request.getAttribute("email") %></span></div>
        <div class="row"><span class="label">Hobbies:</span> <span class="value"><%= request.getAttribute("hobbies") %></span></div>
        <div class="row">
            <span class="label">Short Self-Introduction:</span>
            <div class="bio-box"><%= request.getAttribute("bio") %></div>
        </div>
        <a href="index.html" class="btn-back">&larr; Back to Form</a>
    </div>
</body>
</html>