<%@ page import="java.util.*, com.complaint.DAO.FacultyDAO, com.complaint.model.Faculty" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<link rel="stylesheet" href="AdminDashboard.css">

<div class="header" style="justify-content: space-between;">
    <h2>Faculty Management</h2>
    <button class="btn" onclick="openAddModal()">+ Add Faculty</button>
</div>

<div class="card">
<table class="styled-table">
    <thead>
        <tr>
            <th>ID</th>
            <th>Name</th>
            <th>Branch</th>
            <th>Email</th>
            <th>HOD</th>
            <th>Active</th>
            <th>Actions</th>
        </tr>
    </thead>

    <tbody>
        <%
            List<Faculty> list = FacultyDAO.getAllFaculty();
            for (Faculty f : list) {
        %>
        <tr>
            <td><%=f.getFaculty_id()%></td>
            <td><%=f.getName()%></td>
            <td><%=f.getBranch_name()%></td>
            <td><%=f.getEmail()%></td>

            <td>
                <% if(f.getIs_hod() == 1) { %>
                    <span class="badge success">HOD</span>
                <% } else { %>
                    <span class="badge muted">No</span>
                <% } %>
            </td>

            <td>
                <% if(f.getActive() == 1) { %>
                    <span class="badge info">Active</span>
                <% } else { %>
                    <span class="badge danger">Inactive</span>
                <% } %>
            </td>

            <td class="actions">

                <!-- Toggle HOD -->
                <form action="ToggleHODServlet" method="post" style="display:inline">
                    <input type="hidden" name="id" value="<%=f.getFaculty_id()%>">
                    <input type="hidden" name="makeHOD" value="<%=f.getIs_hod()==1 ? 0 : 1 %>">
                    <button class="btn small">
                        <%=f.getIs_hod()==1 ? "Remove HOD" : "Make HOD" %>
                    </button>
                </form>

                <!-- Activate/Deactivate -->
                <form action="DeactivateFacultyServlet" method="post" style="display:inline">
                    <input type="hidden" name="id" value="<%=f.getFaculty_id()%>">
                    <button class="btn danger small">Delete</button>
                </form>
            </td>
        </tr>
        <% } %>
    </tbody>
</table>
</div>


<!-- ============ ADD FACULTY MODAL ============ -->

<div id="addModal" class="modal">
    <div class="modal-content">
        <h3>Add Faculty</h3>

        <form action="AddFacultyServlet" method="post">

            <input type="text" name="name" placeholder="Name" required>
            <input type="email" name="email" placeholder="Email" required>
            <input type="password" name="password" placeholder="Password" required>
			
			
			
            <select name="branch_id" required>
                <option value="">Select Branch</option>
                <option value="1">CSE</option>
                <option value="2">IT</option>
                <option value="3">ECE</option>
            </select>

            <label><input type="checkbox" name="is_hod" value="1"> Make HOD</label>

            <button type="submit" class="btn primary" style="width:100%">Add</button>
        </form>

        <button onclick="closeAddModal()" class="btn small muted" style="margin-top:10px">Close</button>
    </div>
</div>

<style>
.btn {padding:7px 14px;border-radius:6px;border:none;cursor:pointer;font-weight:600;background:#007bff;color:white;}
.btn.small{padding:4px 10px;font-size:12px}
.btn.danger{background:#e53935}
.btn.info{background:#0288d1}
.btn.primary{background:#7b3fe4}
.btn:hover{opacity:.85}

.badge{padding:4px 10px;border-radius:20px;font-size:11px;color:white;font-weight:700;text-align:center}
.badge.success{background:#4caf50}
.badge.info{background:#0288d1}
.badge.danger{background:#e53935}
.badge.muted{background:#757575}

.modal{
    display:none;position:fixed;top:0;left:0;width:100%;height:100%;
    background:rgba(0,0,0,.5);justify-content:center;align-items:center;
}
.modal-content{
    background:white;padding:20px;border-radius:10px;min-width:300px;max-width:400px;
    animation:fade .3s ease-in-out;
}
@keyframes fade{from{opacity:0;transform:translateY(20px)}to{opacity:1;transform:translateY(0)}}
.modal-form {
    display: flex;
    flex-direction: column;
    gap: 12px;
}

.two-input {
    display: flex;
    gap: 10px;
}

.modal-content input,
.modal-content select {
    width: 100%;
    padding: 8px;
    border-radius: 6px;
    border: 1px solid #ccc;
}


</style>


<script>
function openAddModal() { document.getElementById("addModal").style.display="flex"; }
function closeAddModal() { document.getElementById("addModal").style.display="none"; }
</script>
