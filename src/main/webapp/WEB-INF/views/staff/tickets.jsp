<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>All Tickets</title>

<!-- Bootstrap 5 CDN -->
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">

<style>
    /* Page heading spacing */
    h2 {
        font-weight: 600;
    }

    /* Make forms inside table look clean */
    .status-form {
        display: flex;
        flex-wrap: wrap;
        gap: 10px;
        justify-content: center;
    }

    /* Mobile screen improvement */
    @media (max-width: 576px) {
        .status-form select {
            width: 100%;
        }
        .status-form button {
            width: 100%;
        }
        .view-btn {
            width: 100%;
            margin-top: 5px;
        }
    }
</style>

</head>
<body class="bg-light">

<div class="container mt-5">
    
    <h2 class="mb-4 text-center">All Tickets</h2>

    <div class="card shadow-lg border-0">
        <div class="card-body">
        
            <div class="table-responsive">
                <table class="table table-bordered table-striped table-hover text-center align-middle">
                    <thead class="table-dark">
                        <tr>
                            <th>ID</th>
                            <th>Email</th>
                            <th>Subject</th>
                            <th>Status</th>
                            <th>Action</th>
                        </tr>
                    </thead>

                    <tbody>
                        <c:forEach var="t" items="${tickets}">
                            <tr>
                                <td>${t.id}</td>
                                <td>${t.customerEmail}</td>
                                <td>${t.subject}</td>
                                <td>
                                    <span class="badge bg-info text-dark fs-6">${t.status}</span>
                                </td>

                                <td>
                                    <!-- Status Update Form -->
                                    <form action="/staff/update-status" method="post" class="status-form">
                                        <input type="hidden" name="id" value="${t.id}"/>

                                        <select name="status" class="form-select w-auto">
                                            <option ${t.status=="Pending" ? "selected" : ""}>Pending</option>
                                            <option ${t.status=="In Progress" ? "selected" : ""}>In Progress</option>
                                            <option ${t.status=="Resolved" ? "selected" : ""}>Resolved</option>
                                        </select>

                                        <button type="submit" class="btn btn-primary btn-sm">Update</button>
                                    </form>

                                    <!-- View Button -->
                                    <a href="/staff/ticket/${t.id}" 
                                       class="btn btn-info btn-sm mt-2 view-btn">View</a>

                                </td>
                            </tr>
                        </c:forEach>
                    </tbody>

                </table>
            </div>

        </div>
    </div>

</div>

<!-- Bootstrap JS -->
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>
