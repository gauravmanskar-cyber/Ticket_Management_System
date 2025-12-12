<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<!DOCTYPE html><html><head><title>Tickets</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet"></head>
<body class="bg-light">
<div class="container mt-4">
<h2>All Tickets</h2>

<form method="get" class="row mb-3">
  <div class="col-md-3"><select name="status" class="form-control"><option value="">All</option>
    <option value="OPEN">Open</option><option value="IN_PROGRESS">In Progress</option><option value="CLOSED">Closed</option></select></div>
  <div class="col-md-2"><button class="btn btn-primary">Filter</button></div>
</form>

<table class="table table-bordered">
<thead><tr><th>ID</th><th>Subject</th><th>Email</th><th>Assigned</th><th>Status</th><th>Action</th></tr></thead>
<tbody>
  <c:forEach var="t" items="${tickets}">
    <tr>
      <td>${t.id}</td>
      <td>${t.subject}</td>
      <td>${t.customerEmail}</td>
      <td>${t.assignedStaffEmail}</td>
      <td>${t.status}</td>
      <td>
        <a href="/admin/ticket/${t.id}" class="btn btn-sm btn-info">View</a>
      </td>
    </tr>
  </c:forEach>
</tbody>
</table>
</div></body></html>
