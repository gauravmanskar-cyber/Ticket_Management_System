<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<!DOCTYPE html><html><head><title>Staff List</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet"></head>
<body class="bg-light">
<div class="container mt-4">
<h2>Staff List</h2>
<a href="/admin/staff/add" class="btn btn-success mb-3">Add Staff</a>
<table class="table table-bordered">
<thead><tr><th>ID</th><th>Name</th><th>Email</th><th>Active</th><th>Action</th></tr></thead>
<tbody>
  <c:forEach var="s" items="${staff}">
    <tr>
      <td>${s.id}</td>
      <td>${s.name}</td>
      <td>${s.email}</td>
      <td>${s.active}</td>
      <td>
        <a href="/admin/staff/edit/${s.id}" class="btn btn-sm btn-primary">Edit</a>
        <a href="/admin/staff/toggle/${s.id}" class="btn btn-sm btn-warning">Toggle</a>
        <a href="/admin/staff/delete/${s.id}" class="btn btn-sm btn-danger" onclick="return confirm('Delete?')">Delete</a>
      </td>
    </tr>
  </c:forEach>
</tbody>
</table>
</div>
</body></html>
