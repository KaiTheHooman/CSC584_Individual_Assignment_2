<%-- 
    Document   : viewProfiles
    Created on : Dec 4, 2026, 12:48:27 PM
    Author     : User
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>All Student Profiles</title>
        <style>
            body {
                font-family: Arial, sans-serif;
                background-color: #f4f6f9;
                margin: 0;
                padding: 40px 20px;
            }
            .container {
                max-width:1000px ;
                margin: 0 auto;
                background-color: white;
                padding: 30px;
                border-radius: 5px;
/*                box-shadow: 0 4px 12px rgba(0, 0, 0, 0.1);*/
            }
            background {
                background-color: lightgoldenrodyellow;
            }
            
            h2 {
                margin-top: 0;
                color: black;
            }
            table {
                width: 100%;
                border-collapse: collapse;
                margin-top: 20px;
            }
            th, td {
                padding: 12px;
                text-align: left;
                border-bottom: 1px solid #dddddd;
                border-color: black;
            }
            th {
                background-color: #007bff;
                color: white;
            }
            tr:hover {
                background-color: #f1f5f9;
            }
            .btn {
                display: inline-block;
                margin-top: 20px;
                padding: 10px 18px;
                background-color: #007bff;
                color: #ffffff;
                text-decoration: none;
                font-weight: bold;
                border-radius: 18px;
            }
            .btn:hover {
                background-color: #9999ff;
            }
            .dlt-Btn{
                display: inline-block;
                margin-top: auto;
                padding: 10px 18px;
                background-color: #007bff;
                color: #ffffff;
                text-decoration: none;
                font-weight: bold;
                border-radius: 18px;
                
            }
            
            .dlt-Btn:hover{
                background-color: #9999ff;
            }
            
            .search-btn{
                display: inline-block;
                margin-top: auto;
                padding: 10px 18px;
                background-color: #007bff;
                color: #ffffff;
                text-decoration: none;
                font-weight: bold;
                border-radius: 18px;
            }
            
            .search-btn:hover{
                background-color: #9999ff;
            }
            
            .search-bar{
                display: block;
                border-radius: 8px;
                margin-bottom: 10px;
            }
            
            .reset-btn{
                display: inline-block;
                margin-top: auto;
                padding: 10px 18px;
                background-color: red;
                color: #ffffff;
                text-decoration: none;
                font-weight: bold;
                border-radius: 18px;
            }
            
            .reset-btn:hover{
                background-color: grey;
            }
        </style>
    </head>
    <body>
        <div class="container">
            <h2>View Student Profiles</h2>
            <form action="ProfileServlet" method="get">
                <input type="text" name="keyword" placeholder="Search by Student ID or Name..." value="${param.keyword}" style="search-bar" >
                <button type="submit" class="search-btn">Search</button>
                <a href="ProfileServlet" class="reset-btn">Reset</a>
            </form>
            <table>
                <thead>
                    <tr>
                        
                        <th>Student ID</th>
                        <th>Name</th>
                        <th>Programmes</th>
                        <th>Email</th>
                        <th>Hobbies</th>
                        <th>Introduction</th>
                        <th>Action</th>
                    </tr>
                </thead>
                <tbody>
                    <!--loop for displaying each names-->
                    <c:forEach var="p" items="${profileList}">
                        <tr>
                            <td>${p.studentID}</td>
                            <td>${p.name}</td>
                            <td>${p.programme}</td>
                            <td>${p.email}</td>
                            <td>${p.hobbies}</td>
                            <td>${p.introduction}</td>
                            <td>
                                <a href="ProfileServlet?action=delete&id=${p.studentID}" class="dlt-Btn">
                                   Delete
                                </a>
                            </td>
                        </tr>
                    </c:forEach>
                </tbody>
            </table>

            <a href="index.html" class="btn">Add New Profile</a>
        </div>
    </body>
</html>
