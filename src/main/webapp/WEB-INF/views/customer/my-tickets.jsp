<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    <%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
 <link rel="stylesheet"
          href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css">
</head>
<body class="bg-light">

<div class="container mt-5">
    <h2 class="text-center mb-4">My Tickets</h2>

    <table class="table table-bordered table-hover">
        <thead class="table-dark">
        <tr>
            <th>ID</th>
            <th>Subject</th>
            <th>Description</th>
            <th>Status</th>
            <th>Created At</th>
        </tr>
        </thead>

        <tbody>
        <c:forEach var="t" items="${tickets}">
            <tr>
                <td>${t.id}</td>
                <td>${t.subject}</td>
                <td>${t.description}</td>
                <td>${t.status}</td>
                <td>${t.createdAt}</td>
            </tr>
        </c:forEach>
        </tbody>
    </table>

    <a href="/customer/home" class="btn btn-primary">Back</a>
</div>

</body>
</html>