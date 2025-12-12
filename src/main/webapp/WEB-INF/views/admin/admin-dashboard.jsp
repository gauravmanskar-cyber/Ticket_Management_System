<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<!DOCTYPE html>
<html><head><title>Admin Dashboard</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet"></head>
<body class="bg-light">
<div class="container mt-4">
  <h2>Admin Dashboard</h2>
  <div class="row g-3 mt-3">
    <div class="col-md-3"><div class="card p-3"><h5>Total Tickets</h5><h3>${total}</h3></div></div>
    <div class="col-md-3"><div class="card p-3"><h5>Open</h5><h3>${open}</h3></div></div>
    <div class="col-md-3"><div class="card p-3"><h5>In Progress</h5><h3>${progress}</h3></div></div>
    <div class="col-md-3"><div class="card p-3"><h5>Closed</h5><h3>${closed}</h3></div></div>
  </div>
  <div class="mt-4">
    <a href="/admin/staff" class="btn btn-primary">Manage Staff</a>
    <a href="/admin/tickets" class="btn btn-secondary">View All Tickets</a>
    <a href="/admin/reports" class="btn btn-info">Reports</a>
  </div>
</div>
</body></html>
