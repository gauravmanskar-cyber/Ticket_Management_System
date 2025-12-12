<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>

<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Ticket Details</title>

    <!-- Bootstrap -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
</head>

<body class="bg-light">

<div class="container mt-5">

    <div class="card shadow-lg">
        <div class="card-header bg-primary text-white">
            <h3 class="mb-0">Ticket Details</h3>
        </div>

        <div class="card-body">

            <p><strong>ID:</strong> ${ticket.id}</p>
            <p><strong>Email:</strong> ${ticket.customerEmail}</p>
            <p><strong>Subject:</strong> ${ticket.subject}</p>
            <p><strong>Status:</strong> 
                <span class="badge bg-info text-dark">${ticket.status}</span>
            </p>
            <p><strong>Created At:</strong> ${ticket.createdAt}</p>

            <hr>
            <form action="/staff/update-status" method="post" class="mt-4">
    <input type="hidden" name="id" value="${ticket.id}" />

    <select name="status" class="form-select w-auto d-inline">
        <option ${ticket.status == "Pending" ? "selected" : ""}>Pending</option>
        <option ${ticket.status == "In Progress" ? "selected" : ""}>In Progress</option>
        <option ${ticket.status == "Resolved" ? "selected" : ""}>Resolved</option>
    </select>

    <button type="submit" class="btn btn-primary ms-2">Update Status</button>
</form>
            

            <h5>Description</h5>
            <p>${ticket.description}</p>

            <a href="/staff/tickets" class="btn btn-secondary mt-3">Back</a>
        </div>
    </div>

</div>

</body>
</html>
