<%@ page import="java.util.*, com.complaint.DAO.AdminDAO" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt" %>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="utf-8"/>
  <title>Admin Dashboard — SDITS</title>
  <%
HttpSession session2 = request.getSession(false);
if (session == null || session.getAttribute("admin_id") == null) {
	response.sendRedirect("Login.html?error=unauthorized");
	return;
}
%>
  <meta name="viewport" content="width=device-width,initial-scale=1">
<!--   <style>
    /* Light modern styling + simple animation (keeps it professional) */
    :root{
      --bg:#f6f8fb; --card:#ffffff; --muted:#6b7280; --accent:#7b3fe4;
      --accent-2:#00bcd4; --success:#16a34a; --danger:#ef4444;
    }
    body{font-family:Inter,system-ui,Segoe UI,Roboto,Arial;margin:0;background:var(--bg);color:#111}
    .layout{display:flex;min-height:100vh}
    /* sidebar */
    .sidebar{width:240px;background:linear-gradient(180deg, #ffffff, #fbfbff);border-right:1px solid #e6e9ef;padding:20px;box-shadow:0 6px 20px rgba(11,12,20,.03)}
    .logo{font-weight:800;color:var(--accent);display:flex;align-items:center;gap:10px}
    .nav{margin-top:28px}
    .nav a{display:block;padding:10px 12px;border-radius:8px;color:#222;text-decoration:none;margin-bottom:6px}
    .nav a.active{background:linear-gradient(90deg,var(--accent),var(--accent-2));color:#fff}
    /* main */
    .main{flex:1;padding:28px}
    .header{display:flex;justify-content:space-between;align-items:center;margin-bottom:18px}
    .metrics{display:flex;gap:18px;flex-wrap:wrap}
    .metric{background:var(--card);padding:16px;border-radius:10px;min-width:180px;box-shadow:0 6px 20px rgba(11,12,20,.03)}
    .metric h3{margin:0;font-size:14px;color:var(--muted)}
    .metric p{margin:6px 0 0;font-size:22px;font-weight:700}
    /* filters + table */
    .controls{display:flex;gap:12px;align-items:center;margin:18px 0}
    .controls input, .controls select{padding:8px 10px;border-radius:8px;border:1px solid #dbe2f0}
    table{width:100%;border-collapse:collapse;background:var(--card);border-radius:8px;overflow:hidden}
    th, td{padding:12px;border-bottom:1px solid #eef2f7;text-align:left;font-size:14px}
    th{background:#fbfdff;color:var(--muted);font-weight:700}
    .badge{padding:6px 10px;border-radius:999px;font-weight:700;color:#fff;font-size:13px}
    .pending{background:#f59e0b}
    .progress{background:#3b82f6}
    .resolved{background:var(--success)}
    .rejected{background:var(--danger)}
    .search-wrap{margin-left:auto;display:flex;gap:8px}
    @media(max-width:900px){ .sidebar{display:none} .controls{flex-direction:column;align-items:stretch} .metrics{justify-content:center} }
  </style> -->
  <link rel="stylesheet" href="AdminDashboard.css">
</head>
<body>

<div class="layout">
  <aside class="sidebar">
    <div class="logo">SDITS Admin</div>
    <nav class="nav">
      <a href="AdminDashboard" class="active">Dashboard</a>
     <!--  <a href="ManageStudents">Students</a>
      -->
      <a href=""<%=request.getContextPath()%>/login"" class="acitve">Faculty</a>
     <!--  <a href="ManageComplaints">Complaints</a> --> 
     <form action="LogoutServlet" method="post">
        <button style="
            padding:8px 15px; 
            background:#ff4d4d; 
            border:none; 
            color:white; 
            border-radius:6px; 
            cursor:pointer;
            font-size:14px;">
            Logout
        </button>
    </form>
    </nav>
  </aside>

  <main class="main">
    <div class="header">
      <div>
        <h1>Admin Dashboard</h1>
        <div style="color:var(--muted)">Overview & quick actions</div>
      </div>
      <div style="display:flex;gap:12px;align-items:center">
        <div style="color:var(--muted)">Welcome, Admin</div>
      </div>
    </div>

    <!-- metrics -->
    <div class="metrics">
      <div class="metric">
        <h3>Total Students</h3>
        <p>${totalStudents}</p>
      </div>
      <div class="metric">
        <h3>Total Faculty</h3>
        <p>${totalFaculty}</p>
      </div>
      <div class="metric">
        <h3>Total Complaints</h3>
        <p>${totalComplaints}</p>
      </div>
      <div class="metric">
        <h3>Pending Complaints</h3>
        <p>${pendingComplaints}</p>
      </div>
      <div class="metric">
        <h3>In-Progress</h3>
        <p>${inProgressComplaints}</p>
      </div>
      <div class="metric">
        <h3>Resolved</h3>
        <p>${resolvedComplaints}</p>
      </div>
    </div>

    <!-- filters -->
    <form class="controls" method="post" action="AdminDashboard">
      <select name="status">
        <option value="">All statuses</option>
        <option value="1" ${param.status=='1' ? 'selected':''}>Pending</option>
        <option value="2" ${param.status=='2' ? 'selected':''}>In Progress</option>
        <option value="3" ${param.status=='3' ? 'selected':''}>Resolved</option>
        <option value="4" ${param.status=='4' ? 'selected':''}>Rejected</option>
      </select>

      <select name="branch">
        <option value="">All branches</option>
        <!-- Add branch options from DB if needed -->
        <option value="1">Branch 1</option>
        <option value="2">Branch 2</option>
      </select>

      <select name="sem">
        <option value="">All semesters</option>
        <option value="1">Sem 1</option>
        <option value="2">Sem 2</option>
        <option value="3">Sem 3</option>
        <option value="4">Sem 4</option>
        <option value="5">Sem 5</option>
        <option value="6">Sem 6</option>
        <option value="7">Sem 7</option>
        <option value="8">Sem 8</option>
      </select>

      <div class="search-wrap">
        <input name="q" type="text" placeholder="search roll, faculty, category..." value="${param.q }"/>
        <button type="submit">Filter</button>
      </div>
    </form>

    <!-- complaints table -->
    <div style="margin-top:12px">
      <table>
        <thead>
          <tr>
            <th>#</th>
            <th>Roll No</th>
            <th>Faculty</th>
            <th>Branch</th>
            <th>Sem</th>
            <th>Category</th>
            <th>Complaint</th>
            <th>Status</th>
            <th>Created</th>
          </tr>
        </thead>
        <tbody>
          <c:forEach var="c" items="${complaints}">
            <tr>
              <td>${c.complaint_id}</td>
              <td>${c.roll_no}</td>
              <td><c:out value="${c.faculty_name}" default="-"/></td>
              <td>${c.branch_id}</td>
              <td>${c.sem_id}</td>
              <td><c:out value="${c.category}" default="-"/></td>
              <td><c:out value="${c.complaint_text}" default="-"/></td>
              <td>
                <c:choose>
                  <c:when test="${c.status_id == 1}"><span class="badge pending">Pending</span></c:when>
                  <c:when test="${c.status_id == 2}"><span class="badge progress">In Progress</span></c:when>
                  <c:when test="${c.status_id == 3}"><span class="badge resolved">Resolved</span></c:when>
                  <c:when test="${c.status_id == 4}"><span class="badge rejected">Rejected</span></c:when>
                  <c:otherwise><span class="badge">-</span></c:otherwise>
                </c:choose>
              </td>
              <td><fmt:formatDate value="${c.created_at}" pattern="yyyy-MM-dd HH:mm"/></td>
            </tr>
          </c:forEach>

          <c:if test="${empty complaints}">
            <tr><td colspan="9" style="text-align:center;color:var(--muted)">No complaints found</td></tr>
          </c:if>
        </tbody>
      </table>
    </div>

  </main>
</div>

</body>
</html>
