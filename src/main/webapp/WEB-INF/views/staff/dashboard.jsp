<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Staff Dashboard</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>
<body class="bg-light">

<div class="container mt-5">

    <h2 class="mb-4 text-center">Staff Dashboard</h2>

    <div class="row g-4">

        <div class="col-md-3">
            <div class="card text-center shadow-sm border-primary">
                <div class="card-body">
                    <h5>Total Tickets</h5>
                    <h2 class="text-primary">${total}</h2>
                </div>
            </div>
        </div>

        <div class="col-md-3">
            <div class="card text-center shadow-sm border-warning">
                <div class="card-body">
                    <h5>Pending</h5>
                    <h2 class="text-warning">${pending}</h2>
                </div>
            </div>
        </div>

        <div class="col-md-3">
            <div class="card text-center shadow-sm border-info">
                <div class="card-body">
                    <h5>In Progress</h5>
                    <h2 class="text-info">${progress}</h2>
                </div>
            </div>
        </div>

        <div class="col-md-3">
            <div class="card text-center shadow-sm border-success">
                <div class="card-body">
                    <h5>Resolved</h5>
                    <h2 class="text-success">${resolved}</h2>
                </div>
            </div>
        </div>

        <div class="col-md-12">
            <div class="card text-center shadow-sm border-dark">
                <div class="card-body">
                    <h5>Tickets Created Today</h5>
                    <h2 class="text-dark">${today}</h2>
                </div>
            </div>
        </div>

        <!-- View All Tickets Button -->
        <div class="col-md-12 text-center mt-4">
            <a href="${pageContext.request.contextPath}/staff/tickets" class="btn btn-primary btn-lg">
                View All Tickets
            </a>
        </div>

    </div>
</div>

</body>
</html>
