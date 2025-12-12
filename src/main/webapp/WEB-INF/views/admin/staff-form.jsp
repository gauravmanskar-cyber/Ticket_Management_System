<%@ taglib uri="http://www.springframework.org/tags/form" prefix="form"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<!DOCTYPE html><html><head><title>Add/Edit Staff</title>
<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet"></head>
<body class="bg-light">
<div class="container mt-4">
<h2><c:if test="${not empty staff.id}">Edit Staff</c:if><c:if test="${empty staff.id}">Add Staff</c:if></h2>

<form action="<c:choose><c:when test='${not empty staff.id}'>/admin/staff/add</c:when><c:otherwise>/admin/staff/add</c:otherwise></c:choose>" method="post">
    <input type="hidden" name="id" value="${staff.id}" />
    <div class="mb-3"><label>Name</label><input name="name" value="${staff.name}" class="form-control"/></div>
    <div class="mb-3"><label>Email</label><input name="email" value="${staff.email}" class="form-control"/></div>
    <div class="mb-3"><label>Password</label><input name="password" value="${staff.password}" class="form-control"/></div>
    <div class="mb-3"><label>Active</label>
        <select name="active" class="form-control">
            <option value="true" ${staff.active?'selected':''}>Active</option>
            <option value="false" ${!staff.active?'selected':''}>Inactive</option>
        </select>
    </div>
    <button class="btn btn-primary">Save</button>
</form>

</div></body></html>
