<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<!DOCTYPE html>
<html>
<head>
    <title>Reports | Admin Panel</title>

    <!-- Bootstrap CDN -->
    <link rel="stylesheet"
          href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css">

    <style>
        body {
            background: #f4f6f9;
        }
        .card {
            border-radius: 12px;
            box-shadow: 0 2px 6px rgba(0,0,0,0.1);
        }
        .heading {
            font-weight: 700;
            letter-spacing: .5px;
        }
    </style>
</head>

<body>

    <!-- NAVBAR -->
    <nav class="navbar navbar-dark bg-dark px-4">
        <a class="navbar-brand" href="/admin/dashboard">Admin Dashboard</a>
        <a class="btn btn-danger" href="/admin/logout">Logout</a>
    </nav>

    <div class="container mt-4">

        <h2 class="heading mb-3">Reports</h2>

        <!-- SUMMARY CARDS -->
        <div class="row g-3 mb-4">
            <div class="col-md-3">
                <div class="card p-3">
                    <h5>Total Users</h5>
                    <h3>${totalUsers}</h3>
                </div>
            </div>

            <div class="col-md-3">
                <div class="card p-3">
                    <h5>Total Staff</h5>
                    <h3>${totalStaff}</h3>
                </div>
            </div>

            <div class="col-md-3">
                <div class="card p-3">
                    <h5>Active Accounts</h5>
                    <h3>${activeCount}</h3>
                </div>
            </div>

            <div class="col-md-3">
                <div class="card p-3">
                    <h5>Inactive Accounts</h5>
                    <h3>${inactiveCount}</h3>
                </div>
            </div>
        </div>

        <!-- FILTER -->
        <div class="card p-3 mb-3">
            <form action="/admin/reports" method="get" class="row g-3">
                <div class="col-md-4">
                    <label>Status</label>
                    <select class="form-control" name="status">
                        <option value="">All</option>
                        <option value="active">Active</option>
                        <option value="inactive">Inactive</option>
                    </select>
                </div>

                <div class="col-md-4">
                    <label>Role</label>
                    <select class="form-control" name="role">
                        <option value="">All</option>
                        <option value="STAFF">Staff</option>
                        <option value="USER">User</option>
                    </select>
                </div>

                <div class="col-md-4">
                    <label>&nbsp;</label>
                    <button type="submit" class="btn btn-primary w-100">Filter</button>
                </div>
            </form>
        </div>

        <!-- TABLE -->
        <div class="card p-3">
            <h5 class="mb-3">User Report</h5>
            <table class="table table-bordered table-hover">
                <thead class="table-dark">
                <tr>
                    <th>ID</th>
                    <th>Email</th>
                    <th>Role</th>
                    <th>Status</th>
                    <th>Registered Date</th>
                </tr>
                </thead>

                <tbody>
                <c:forEach items="${usersList}" var="u">
                    <tr>
                        <td>${u.id}</td>
                        <td>${u.email}</td>
                        <td>${u.role}</td>
                        <td>
                            <c:choose>
                                <c:when test="${u.active}">
                                    <span class="badge bg-success">Active</span>
                                </c:when>
                                <c:otherwise>
                                    <span class="badge bg-danger">Inactive</span>
                                </c:otherwise>
                            </c:choose>
                        </td>
                        <td>${u.createdAt}</td>
                    </tr>
                </c:forEach>
                </tbody>
            </table>
        </div>

    </div>

</body>
</html>
