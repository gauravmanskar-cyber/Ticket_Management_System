<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light">

<div class="container mt-5">

    <h2 class="mb-4 text-center">Staff Dashboard</h2>

    <div class="row">

        <div class="col-md-4">
            <a href="/staff/tickets" class="text-decoration-none">
                <div class="card shadow p-4 text-center">
                    <h4>All Tickets</h4>
                    <p>View & Update Tickets</p>
                </div>
            </a>
        </div>

        <div class="col-md-4">
            <a href="#" class="text-decoration-none">
                <div class="card shadow p-4 text-center">
                    <h4>Profile</h4>
                    <p>View Staff Profile</p>
                </div>
            </a>
        </div>

        <div class="col-md-4">
            <a href="/logout" class="text-decoration-none">
                <div class="card shadow p-4 text-center">
                    <h4>Logout</h4>
                    <p>Exit Staff Panel</p>
                </div>
            </a>
        </div>

    </div>

</div>

</body>
</html>