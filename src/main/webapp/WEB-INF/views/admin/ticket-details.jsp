<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<!DOCTYPE html><html><head><title>Ticket Details</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet"></head>
<body class="bg-light">
<div class="container mt-4">
<h2>Ticket #${ticket.id}</h2>

<div class="card p-3 mb-3">
  <p><strong>Subject:</strong> ${ticket.subject}</p>
  <p><strong>Description:</strong> ${ticket.description}</p>
  <p><strong>Status:</strong> ${ticket.status}</p>
  <p><strong>Assigned:</strong> ${ticket.assignedStaffEmail}</p>
</div>

<!-- Assign -->
<form action="/admin/ticket/assign" method="post" class="row g-2 mb-3">
  <input type="hidden" name="id" value="${ticket.id}"/>
  <div class="col-md-4">
    <select name="staffEmail" class="form-control">
      <c:forEach var="s" items="${staffList}">
        <option value="${s.email}" ${ticket.assignedStaffEmail==s.email?'selected':''}>${s.name} (${s.email})</option>
      </c:forEach>
    </select>
  </div>
  <div class="col-md-2"><button class="btn btn-primary">Assign</button></div>
</form>

<!-- Remarks -->
<h4>Remarks</h4>
<div class="mb-3">
  <c:forEach var="r" items="${remarks}">
    <div class="border p-2 mb-2">
      <small>${r.createdAt} - <strong>${r.authorEmail}</strong></small>
      <p>${r.remark}</p>
    </div>
  </c:forEach>
</div>

<form action="/admin/ticket/remark" method="post">
  <input type="hidden" name="ticketId" value="${ticket.id}"/>
  <input type="hidden" name="authorEmail" value="admin@example.com" />
  <div class="mb-3"><textarea name="remark" class="form-control" rows="3" required></textarea></div>
  <button class="btn btn-success">Add Remark</button>
</form>

<a href="/admin/tickets" class="btn btn-secondary mt-3">Back to tickets</a>
</div></body></html>
