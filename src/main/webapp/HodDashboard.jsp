<%-- <%@ page import="java.util.*, com.complaint.model.Complaint"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>HOD Dashboard</title>
<%
HttpSession session2 = request.getSession(false);
if (session == null || session.getAttribute("hod_id") == null) {
	response.sendRedirect("Login.html?error=unauthorized");
	return;
}
%>
<style type="text/css"><style>/* === GENERAL PAGE DESIGN === */
body {
    font-family: "Segoe UI", Arial, sans-serif;
    background: #f5f6fa;
    margin: 0;
}

/* === TOP BAR === */
.topbar {
    background: #ffffff;
    padding: 18px 30px;
    display: flex;
    justify-content: space-between;
    align-items: center;
    box-shadow: 0 2px 6px rgba(0,0,0,0.12);
    position: sticky;
    top: 0;
    z-index: 10;
}

.logout-btn {
    padding: 8px 16px;
    background: #ff4747;
    border: none;
    border-radius: 6px;
    color: white;
    cursor: pointer;
}

/* === SUMMARY SECTION (perfect responsive grid) === */
.summary-container {
    margin: 25px 30px;
    display: grid;
    grid-template-columns: repeat(auto-fit, minmax(180px, 1fr));
    gap: 20px;
}

.summary-card {
    background: white;
    margin-left: 20px;
    padding: 20px;
    border-radius: 12px;
    text-align: center;
    font-size: 15px;
    font-weight: 700;
    color: #444;
    box-shadow: 0 4px 12px rgba(0,0,0,0.08);
}

.summary-card span {
    font-size: 30px;
    margin-top: 5px;
    display: block;
    font-weight: 800;
}

/* === FILTER BOX === */
.filter-box {
    background: white;
    padding: 15px 20px;
    border-radius: 12px;
    box-shadow: 0 4px 12px rgba(0,0,0,0.06);
    margin: 0 30px 20px 40px;
    display: inline;
    align-items: center;
    gap: 20px;
}

/* === TABLE SECTION === */
.table-container {
    margin: 0 30px 40px 30px;
    background: white;
    padding: 20px;
    border-radius: 12px;
    box-shadow: 0 4px 12px rgba(0,0,0,0.06);
}

.table-wrapper {
    overflow-x: auto;
}

table {
    width: 100%;
    border-collapse: collapse;
}

th {
	margin: auto 4px;
    background: #222;
    color: white;
    padding: 12px;
    font-size: 14px;
    text-align: left;
}

td {
    padding: 12px;
    border-bottom: 1px solid #ddd;
}

/* BADGES */
.badge {
    padding: 6px 12px;
    border-radius: 8px;
    font-weight: 600;
    color: white;
}
.badge.pending { background: #d99100; }
.badge.progress { background: #0275ff; }
.badge.resolved { background: #28a745; }
.badge.rejected { background: #d63031; }

.view-btn, .update-btn {
    padding: 6px 12px;
    border-radius: 6px;
    border: none;
    color: white;
    cursor: pointer;
}
.view-btn { background: #222; }
.update-btn { background: #111; }

button{
    display: inline;
  --bezier: cubic-bezier(0.22, 0.61, 0.36, 1);
  --edge-light: hsla(0, 0%, 50%, 0.8);
  --text-light: rgba(255, 255, 255, 0.4);
  --back-color: 240, 40%;

  cursor: pointer;
  padding: 0.7em 1em;
  border-radius: 0.5em;
  min-height: 2.4em;
  min-width: 3em;
  display: flex;
  align-items: center;
  gap: 0.5em;

  font-size: 18px;
  letter-spacing: 0.05em;
  line-height: 1;
  font-weight: bold;

  background: linear-gradient(
    140deg,
    hsla(var(--back-color), 50%, 1) min(2em, 20%),
    hsla(var(--back-color), 50%, 0.6) min(8em, 100%)
  );
  color: hsla(0, 0%, 90%);
  border: 0;
  box-shadow: inset 0.4px 1px 4px var(--edge-light);

  transition: all 0.1s var(--bezier);
}

.button:hover {
  --edge-light: hsla(0, 0%, 50%, 1);
  text-shadow: 0px 0px 10px var(--text-light);
  box-shadow: inset 0.4px 1px 4px var(--edge-light),
    2px 4px 8px hsla(0, 0%, 0%, 0.295);
  transform: scale(1.1);
}

.button:active {
  --text-light: rgba(255, 255, 255, 1);

  background: linear-gradient(
    140deg,
    hsla(var(--back-color), 50%, 1) min(2em, 20%),
    hsla(var(--back-color), 50%, 0.6) min(8em, 100%)
  );
  box-shadow: inset 0.4px 1px 8px var(--edge-light),
    0px 0px 8px hsla(var(--back-color), 50%, 0.6);
  text-shadow: 0px 0px 20px var(--text-light);
  color: hsla(0, 0%, 100%, 1);
  letter-spacing: 0.1em;
  transform: scale(1)

}
h2{
    margin: 30px;
}
.Apply{
    display: inline;

}
filter-label{
    margin-left: 20px;
}

</style>
</head>

<body>
<%
    String hodName = (String) session.getAttribute("hod_name");
    String branchName = (String) session.getAttribute("branch_name");
%>

<div style="
    width:100%vw; 
    background:#ffffff; 
    padding:15px 25px; 
    display:flex; 
    justify-content:space-between; 
    align-items:center; 
    box-shadow:0 2px 6px rgba(0,0,0,0.1);
    border-radius: 8px;
    margin-bottom: 20px;
    font-size: 24px;
">
    <div style="font-size:18px; font-weight:600; color:#333;">
        HOD: <%= hodName %>  
    </div>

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
</div>


	<h2>HOD Dashboard</h2>

	<div class="container">

		<!-- SUMMARY CARD -->
		<div style="display:flex; gap:20px; margin-bottom:25px;">
    <div class="summary-card">
        Total <br> <span>${total}</span>
    </div>
    <div class="summary-card" style="border-left:6px solid #d99100;">
        Pending <br> <span>${pending}</span>
    </div>
    <div class="summary-card" style="border-left:6px solid #007bff;">
        In Progress <br> <span>${progress}</span>
    </div>
    <div class="summary-card" style="border-left:6px solid #28a745;">
        Resolved <br> <span>${resolved}</span>
    </div>
</div>


		<!-- ALL COMPLAINTS -->
		<div class="filter-box">
			<h3>All Complaints</h3>
			<form action="HodFilterServlet" method="Get" style="margin-bottom:20px;">
    <label>Filter by Status:</label>
    <select name="status">
    <option value="all" ${param.status == 'all' ? 'selected' : ''}>All</option>
    <option value="1" ${param.status == '1' ? 'selected' : ''}>Pending</option>
    <option value="2" ${param.status == '2' ? 'selected' : ''}>In Progress</option>
    <option value="3" ${param.status == '3' ? 'selected' : ''}>Resolved</option>
    <option value="4" ${param.status == '4' ? 'selected' : ''}>Rejected</option>
</select>


    <button type="submit">Apply</button>
</form></div>
			

<div class="table-wrapper">
			<table>
				<tr>
					<th>ID</th>
					<th>Roll No</th>
					<th>Faculty</th>
					<th>Branch id</th>
					<th>Branch name</th>
					<th>Sem</th>
					<th>date</th>
					<th>Category</th>
					<th>Description</th>
					<th>View</th>
					<th>Status</th>
					<th>Action</th>
					<th>update</th>

				</tr>

				<c:forEach var="c" items="${complaints}">
					<tr>
						<td>${c.complaint_id}</td>
						<td>${c.roll_no}</td>
						<td>${c.faculty_name}</td>
						<td>${c.branch_id}</td>
						<td>${c.branch_name}</td>
						<td>${c.sem_id}</td>
						<td>${c.created_at}</td>
					    <td>${c.category_name}</td>
					    
 						<td>${c.complaint_text}</td>
						<td>
							<button type="button"
								onclick="openModal('${c.complaint_id}', '${c.roll_no}', '${c.faculty_name}', '${c.sem_id}', '${c.branch_id}', '${c.complaint_text}')">
								View</button>
						</td>



						<td><c:choose>
								<c:when test="${c.status_id == 1}">
									<span class="badge pending">Pending</span>
								</c:when>
								<c:when test="${c.status_id == 2}">
									<span class="badge progress">In Progress</span>
								</c:when>
								<c:when test="${c.status_id == 3}">
									<span class="badge resolved">Resolved</span>
								</c:when>
								<c:when test="${c.status_id == 4}">
									<span class="badge rejected">Rejected</span>
								</c:when>
							</c:choose></td>

						<td>
							<form action="UpdateComplaintStatusServlet" method="post"
								style="display: flex; gap: 10px;">

								<input type="hidden" name="id" value="${c.complaint_id}">

								<select name="status">
									<option value="1">Pending</option>
									<option value="2">In Progress</option>
									<option value="3">Resolved</option>
									<option value="4">Rejected</option>
								</select> <input type="text" name="remarks" placeholder="Remarks"
									style="padding: 6px; border-radius: 6px;" required />

								<button type="submit">Update</button>
							</form>
						</td>

					</tr>
				</c:forEach>

			</table>
</div>
		</div>

	
	<!-- HOD APPROVAL MODAL -->
<div id="hodModal" 
     style="display:none; position:fixed; top:0; left:0; width:100%; height:100%;
            background:rgba(0,0,0,0.6); display:flex; justify-content:center; align-items:center;">

    <div style="background:white; padding:25px; border-radius:12px; width:450px;">

        <h3>Complaint Details</h3>
        <p><b>Complaint ID:</b> <span id="m_id"></span></p>
        <p><b>Roll No:</b> <span id="m_roll"></span></p>
        <p><b>Faculty:</b> <span id="m_faculty"></span></p>
        <p><b>Branch:</b> <span id="m_branch"></span></p>
        <p><b>Semester:</b> <span id="m_sem"></span></p>
        <p><b>Description:</b><br><span id="m_text"></span></p>

        <hr>

        <form action="UpdateComplaintStatusServlet" method="post">
            <input type="hidden" name="id" id="modal_complaint_id">

            <label>Update Status:</label>
            <select name="status" style="width:100%; padding:8px; margin-bottom:10px;">
                <option value="1">Pending</option>
                <option value="2">In Progress</option>
                <option value="3">Resolved</option>
                <option value="4">Rejected</option>
            </select>

            <input type="text" name="remarks" placeholder="Remarks..." 
                   style="width:100%; padding:8px; margin-bottom:10px;" required>

            <button type="submit" style="padding:10px; width:100%; background:#333; color:white; border:none;">
                Update
            </button>
        </form>

        <br>
        <button onclick="closeModal()" style="width:100%; padding:10px;">Close</button>

    </div>
</div>
	<script>
function openModal(id, roll, faculty, sem, branch, text) {
    document.getElementById("m_id").innerText = id;
    document.getElementById("m_roll").innerText = roll;
    document.getElementById("m_faculty").innerText = faculty;
    document.getElementById("m_sem").innerText = sem;
    document.getElementById("m_branch").innerText = branch;
    document.getElementById("m_text").innerText = text;

    document.getElementById("modal_complaint_id").value = id;

    document.getElementById("hodModal").style.display = "flex";
}

function closeModal() {
    document.getElementById("hodModal").style.display = "none";
}
</script>
	

</body>
</html>
 --%><%@ page import="java.util.*, com.complaint.model.Complaint"%>
<%-- <%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>new 

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>HOD Dashboard</title>

<%
HttpSession session2 = request.getSession(false);
if (session == null || session.getAttribute("hod_id") == null) {
    response.sendRedirect("Login.html?error=unauthorized");
    return;
}
String hodName = (String) session.getAttribute("hod_name");
%>

<link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;600;800&display=swap" rel="stylesheet">

<style>
/* === RESET === */
*{ margin:0; padding:0; box-sizing:border-box; }

/* === BASE === */
body{
    font-family:"Poppins", sans-serif;
    background:#eef1f7;
}

/* === TOP BAR === */
.topbar{
    background:white;
    padding:15px 30px;
    display:flex;
    justify-content:space-between;
    align-items:center;
    font-weight:600;
    font-size:18px;
    box-shadow:0 2px 10px rgba(0,0,0,.08);
}
.btn-logout{
    padding:7px 15px;
    background:#d63031;
    border:none;
    border-radius:6px;
    color:white;
    cursor:pointer;
    transition:.2s;
}
.btn-logout:hover{ background:#b71c1c; }

/* === TITLE === */
h2{
    margin:25px 30px 10px;
    font-size:24px;
}

/* === SUMMARY CARDS === */
.summary-container{
    margin:20px 30px;
    display:grid;
    gap:20px;
    grid-template-columns:repeat(auto-fit,minmax(180px,1fr));
}
.summary-card{
    background:white;
    padding:20px;
    border-radius:12px;
    border-left:5px solid #222;
    text-align:center;
    font-size:15px;
    font-weight:700;
    color:#444;
    box-shadow:0 3px 12px rgba(0,0,0,0.07);
}
.summary-card span{
    font-size:30px;
    font-weight:800;
    display:block;
    margin-top:5px;
}

/* === FILTER === */
.filter-box{
    background:white;
    padding:15px 20px;
    margin:0 30px 20px;
    border-radius:12px;
    display:flex;
    align-items:center;
    gap:10px;
    box-shadow:0 3px 12px rgba(0,0,0,0.05);
}
select,input{
    padding:7px;
    border-radius:6px;
    border:1px solid #777;
}

/* === TABLE === */
table{
    width:100%;
    margin:0 30px 40px;
    border-collapse:collapse;
    background:white;
    box-shadow:0 3px 12px rgba(0,0,0,0.08);
}
th{
    background:#111;
    color:white;
    padding:12px;
    font-size:14px;
    text-align:left;
}
td{
    padding:10px;
    border-bottom:1px solid #eee;
}

/* === BADGES === */
.badge{ padding:6px 10px; border-radius:6px; font-size:12px; color:white; font-weight:600; }
.pending{ background:#e09100; }
.progress{ background:#007bff; }
.resolved{ background:#28a745; }
.rejected{ background:#d63031; }

/* === BUTTONS === */
.btn{
    padding:6px 12px;
    font-size:13px;
    border:none;
    border-radius:6px;
    cursor:pointer;
}
.btn-dark{ background:#222; color:white; }
.btn-dark:hover{ opacity:.8; }

/* === MODAL === */
#hodModal{
    display:none; position:fixed; top:0; left:0; width:100%; height:100%;
    background:rgba(0,0,0,0.65); justify-content:center; align-items:center;
}
.modal-box{
    background:white;
    width:450px;
    padding:25px;
    border-radius:12px;
}
.close-btn{
    width:100%; padding:10px; background:#888; border:none; border-radius:6px; cursor:pointer;
}
.close-btn:hover{ background:#555; }
</style>
</head>

<body>

<div class="topbar">
    <span>HOD: <%= hodName %></span>
    <form action="LogoutServlet" method="post"><button class="btn-logout">Logout</button></form>
</div>

<h2>Dashboard Overview</h2>

<div class="summary-container">
    <div class="summary-card">Total <span>${total}</span></div>
    <div class="summary-card" style="border-left-color:#e09100">Pending <span>${pending}</span></div>
    <div class="summary-card" style="border-left-color:#007bff">Progress <span>${progress}</span></div>
    <div class="summary-card" style="border-left-color:#28a745">Resolved <span>${resolved}</span></div>
</div>

<form action="HodFilterServlet" method="get" class="filter-box">
    <label>Status:</label>
    <select name="status">
        <option value="all">All</option>
        <option value="1">Pending</option>
        <option value="2">In Progress</option>
        <option value="3">Resolved</option>
        <option value="4">Rejected</option>
    </select>
    <button class="btn-dark" type="submit">Apply</button>
</form>

<table>
    <tr>
        <th>ID</th><th>Roll</th><th>Faculty</th><th>Branch</th><th>Sem</th>
        <th>Date</th><th>Category</th><th>Description</th><th>View</th><th>Status</th><th>Update</th>
    </tr>
    <c:forEach var="c" items="${complaints}">
    <tr>
        <td>${c.complaint_id}</td>
        <td>${c.roll_no}</td>
        <td>${c.faculty_name}</td>
        <td>${c.branch_name}</td>
        <td>${c.sem_id}</td>
        <td>${c.created_at}</td>
        <td>${c.category_name}</td>
        <td style="max-width:220px; white-space:nowrap; overflow:hidden; text-overflow:ellipsis;">
            ${c.complaint_text}
        </td>

        <td><button class="btn-dark"
            onclick="openModal('${c.complaint_id}','${c.roll_no}','${c.faculty_name}','${c.branch_name}','${c.sem_id}','${c.complaint_text}')">
            View</button>
        </td>

        <td>
            <c:choose>
                <c:when test="${c.status_id==1}"><span class="badge pending">Pending</span></c:when>
                <c:when test="${c.status_id==2}"><span class="badge progress">Progress</span></c:when>
                <c:when test="${c.status_id==3}"><span class="badge resolved">Resolved</span></c:when>
                <c:otherwise><span class="badge rejected">Rejected</span></c:otherwise>
            </c:choose>
        </td>

        <td>
            <form action="UpdateComplaintStatusServlet" method="post">
                <input type="hidden" name="id" value="${c.complaint_id}">
                <select name="status">
                    <option value="1">Pending</option>
                    <option value="2">In Progress</option>
                    <option value="3">Resolved</option>
                    <option value="4">Rejected</option>
                </select>
                <input type="text" name="remarks" required placeholder="Remarks">
                <button class="btn-dark" type="submit">✓</button>
            </form>
        </td>
    </tr>
    </c:forEach>
</table>

<!-- MODAL -->
<div id="hodModal">
    <div class="modal-box">
        <h3>Complaint Details</h3>
        <p><b>ID:</b> <span id="m_id"></span></p>
        <p><b>Roll:</b> <span id="m_roll"></span></p>
        <p><b>Faculty:</b> <span id="m_faculty"></span></p>
        <p><b>Branch:</b> <span id="m_branch"></span></p>
        <p><b>Sem:</b> <span id="m_sem"></span></p>
        <p><b>Description:</b><br><span id="m_text"></span></p>
        <button class="close-btn" onclick="closeModal()">Close</button>
    </div>
</div>

<script>
function openModal(id,roll,faculty,branch,sem,text){
    document.getElementById("m_id").innerText=id;
    document.getElementById("m_roll").innerText=roll;
    document.getElementById("m_faculty").innerText=faculty;
    document.getElementById("m_branch").innerText=branch;
    document.getElementById("m_sem").innerText=sem;
    document.getElementById("m_text").innerText=text;
    document.getElementById("hodModal").style.display="flex";
}
function closeModal(){ document.getElementById("hodModal").style.display="none"; }
</script>

</body>
</html>
  --%><%@ page import="java.util.*, com.complaint.model.Complaint" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>HOD Dashboard</title>

    <%
        HttpSession session2 = request.getSession(false);
        if (session == null || session.getAttribute("hod_id") == null) {
            response.sendRedirect("Login.html?error=unauthorized");
            return;
        }
        String hodName = (String) session.getAttribute("hod_name");
    %>

    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;600;700;800&display=swap" rel="stylesheet">

    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: "Poppins", sans-serif;
            background: #f3f5fb;
            color: #222;
        }

        /* TOPBAR */
        .topbar {
            background: #ffffff;
            padding: 14px 32px;
            display: flex;
            justify-content: space-between;
            align-items: center;
            box-shadow: 0 2px 12px rgba(0,0,0,0.08);
            position: sticky;
            top: 0;
            z-index: 5;
        }
        .topbar-title {
            font-size: 18px;
            font-weight: 600;
        }
        .btn-logout {
            padding: 7px 16px;
            background: #e53935;
            border: none;
            border-radius: 6px;
            color: #fff;
            cursor: pointer;
            font-size: 13px;
            font-weight: 500;
            transition: 0.2s;
        }
        .btn-logout:hover {
            background: #c62828;
        }

        /* PAGE WRAPPER */
        .page {
            padding: 22px 32px 40px;
        }

        h2 {
            font-size: 24px;
            margin-bottom: 8px;
        }

        /* SUMMARY CARDS */
        .summary-container {
            margin: 18px 0 20px;
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(190px, 1fr));
            gap: 18px;
        }
        .summary-card {
            background: #fff;
            padding: 18px 16px;
            border-radius: 14px;
            box-shadow: 0 3px 14px rgba(0,0,0,0.06);
            border-top: 4px solid #111;
            display: flex;
            flex-direction: column;
            justify-content: center;
            align-items: flex-start;
        }
        .summary-label {
            font-size: 14px;
            font-weight: 600;
            color: #555;
        }
        .summary-value {
            font-size: 30px;
            font-weight: 800;
            margin-top: 6px;
        }
        .summary-card.pending { border-color: #ff9800; }
        .summary-card.progress { border-color: #1976d2; }
        .summary-card.resolved { border-color: #2e7d32; }

        /* FILTER BAR */
        .filter-box {
            background: #fff;
            padding: 14px 18px;
            border-radius: 12px;
            box-shadow: 0 3px 12px rgba(0,0,0,0.05);
            margin-bottom: 18px;
            display: flex;
            flex-wrap: wrap;
            align-items: center;
            gap: 10px;
        }
        .filter-box label {
            font-size: 14px;
            font-weight: 500;
        }
        .select,
        .input {
            padding: 7px 10px;
            border-radius: 6px;
            border: 1px solid #b0b0b0;
            font-size: 13px;
            outline: none;
        }
        .btn {
            padding: 7px 14px;
            border-radius: 6px;
            border: none;
            cursor: pointer;
            font-size: 13px;
            font-weight: 500;
            transition: 0.2s;
        }
        .btn-primary {
            background: #111;
            color: #fff;
        }
        .btn-primary:hover {
            opacity: 0.85;
        }

        /* TABLE */
        .table-wrapper {
            background: #fff;
            border-radius: 12px;
            box-shadow: 0 3px 14px rgba(0,0,0,0.08);
            overflow: hidden;
        }
        .table-scroll {
            overflow-x: auto;
        }
        table {
            width: 100%;
            border-collapse: collapse;
            min-width: 950px; /* avoid cramping on desktop */
        }
        thead {
            background: #111;
            color: #fff;
        }
        th, td {
            padding: 10px 10px;
            font-size: 13px;
            text-align: center;
            white-space: nowrap;
        }
        th {
            font-weight: 600;
        }
        tbody tr:nth-child(even) {
            background: #fafafa;
        }
        tbody tr:hover {
            background: #f1f5ff;
        }

        /* Narrow some columns */
        th.col-id, td.col-id { width: 60px; }
        th.col-roll, td.col-roll { width: 110px; }
        th.col-sem, td.col-sem { width: 60px; text-align: center; }
        th.col-date, td.col-date { width: 150px; }
        th.col-view, td.col-view { width: 70px; text-align: center; }
        th.col-status, td.col-status { width: 90px; text-align: center; }
        th.col-update, td.col-update { width: 220px; }

        /* Description truncated in table */
        .desc-cell {
        		text-align:left;
            max-width: 260px;
            white-space: nowrap;
            overflow: hidden;
            text-overflow: ellipsis;
        }

        /* BADGES */
        .badge {
            display: inline-block;
            padding: 4px 9px;
            border-radius: 20px;
            font-size: 11px;
            font-weight: 600;
            color: #fff;
        }
        .badge.pending { background: #ff9800; }
        .badge.progress { background: #1976d2; }
        .badge.resolved { background: #2e7d32; }
        .badge.rejected { background: #d32f2f; }

        /* BUTTON STYLES */
        .btn-view {
            background: #111;
            color: #fff;
            padding: 5px 12px;
            border-radius: 6px;
            border: none;
            cursor: pointer;
            font-size: 12px;
        }
        .btn-view:hover {
            opacity: 0.85;
        }
        .btn-small {
            padding: 5px 10px;
            font-size: 12px;
        }

        .update-select {
            padding: 5px 8px;
            border-radius: 6px;
            border: 1px solid #bbb;
            font-size: 12px;
        }
        .update-remarks {
            padding: 5px 8px;
            border-radius: 6px;
            border: 1px solid #bbb;
            font-size: 12px;
            width: 110px;
        }

        /* MODAL */
        #hodModal {
            display: none;
            position: fixed;
            top: 0; left: 0;
            width: 100%; height: 100%;
            background: rgba(0,0,0,0.65);
            justify-content: center;
            align-items: center;
            z-index: 20;
        }
        .modal-box {
            background: #fff;
            width: 480px;
            max-width: 90%;
            padding: 22px 22px 18px;
            border-radius: 14px;
            box-shadow: 0 6px 20px rgba(0,0,0,0.35);
        }
        .modal-box h3 {
            margin-bottom: 10px;
            font-size: 18px;
        }
        .modal-row {
            margin-bottom: 6px;
            font-size: 14px;
        }
        .modal-row b {
            display: inline-block;
            width: 95px;
        }
        .modal-desc {
            margin-top: 6px;
            padding: 8px;
            background: #fafafa;
            border-radius: 6px;
            max-height: 180px;
            overflow-y: auto;
            font-size: 13px;
        }
        .modal-footer {
            margin-top: 14px;
            display: flex;
            justify-content: flex-end;
        }
        .btn-close {
            background: #9e9e9e;
            color: #fff;
        }
        .btn-close:hover {
            background: #757575;
        }

        @media (max-width: 768px) {
            .page { padding: 18px 16px 32px; }
            .topbar { padding: 12px 18px; }
        }
    </style>
</head>
<body>

<div class="topbar">
    <div class="topbar-title">HOD: <%= hodName %></div>
    <form action="LogoutServlet" method="post">
        <button class="btn-logout" type="submit">Logout</button>
    </form>
</div>

<div class="page">

    <h2>Dashboard Overview</h2>

    <!-- SUMMARY CARDS -->
    <div class="summary-container">
        <div class="summary-card">
            <span class="summary-label">Total</span>
            <span class="summary-value">${total}</span>
        </div>
        <div class="summary-card pending">
            <span class="summary-label">Pending</span>
            <span class="summary-value">${pending}</span>
        </div>
        <div class="summary-card progress">
            <span class="summary-label">Progress</span>
            <span class="summary-value">${progress}</span>
        </div>
        <div class="summary-card resolved">
            <span class="summary-label">Resolved</span>
            <span class="summary-value">${resolved}</span>
        </div>
    </div>

    <!-- FILTER BOX -->
    <form class="filter-box" action="HodFilterServlet" method="get">
        <label for="statusSelect">Status:</label>
        <select id="statusSelect" name="status" class="select">
            <option value="all">All</option>
            <option value="1">Pending</option>
            <option value="2">In Progress</option>
            <option value="3">Resolved</option>
            <option value="4">Rejected</option>
        </select>
        <button type="submit" class="btn btn-primary">Apply</button>
    </form>

    <!-- TABLE -->
    <div class="table-wrapper">
        <div class="table-scroll">
            <table>
                <thead>
                    <tr>
                        <th class="col-id">ID</th>
                        <th class="col-roll">Roll</th>
                        <th>Faculty</th>
                        <th>Branch</th>
                        <th class="col-sem">Sem</th>
                        <th class="col-date">Date</th>
                        <th>Category</th>
                        <th>Description</th>
                        <th class="col-view">View</th>
                        <th class="col-status">Status</th>
                        <th class="col-update">Update</th>
                    </tr>
                </thead>
                <tbody>
                <c:forEach var="c" items="${complaints}">
                    <tr>
                        <td class="col-id">${c.complaint_id}</td>
                        <td class="col-roll">${c.roll_no}</td>
                        <td>${c.faculty_name}</td>
                        <td>${c.branch_name}</td>
                        <td class="col-sem">${c.sem_id}</td>
                        <td class="col-date">${c.created_at}</td>
                        <td>${c.category_name}</td>

                        <td class="desc-cell">
                            ${c.complaint_text}
                        </td>

                        <!-- VIEW BUTTON -->
                        <td class="col-view">
                            <button type="button"
                                    class="btn-view"
                                    onclick="openModal(this)"
                                    data-id="${c.complaint_id}"
                                    data-roll="${c.roll_no}"
                                    data-faculty="${c.faculty_name}"
                                    data-branch="${c.branch_name}"
                                    data-sem="${c.sem_id}"
                                    data-text="${c.complaint_text}">
                                View
                            </button>
                        </td>

                        <!-- STATUS BADGE -->
                        <td class="col-status">
                            <c:choose>
                                <c:when test="${c.status_id == 1}">
                                    <span class="badge pending">Pending</span>
                                </c:when>
                                <c:when test="${c.status_id == 2}">
                                    <span class="badge progress">In Progress</span>
                                </c:when>
                                <c:when test="${c.status_id == 3}">
                                    <span class="badge resolved">Resolved</span>
                                </c:when>
                                <c:otherwise>
                                    <span class="badge rejected">Rejected</span>
                                </c:otherwise>
                            </c:choose>
                        </td>

                        <!-- UPDATE FORM -->
                        <td class="col-update">
                            <form action="UpdateComplaintStatusServlet" method="post" style="display:flex; gap:6px; align-items:center;">
                                <input type="hidden" name="id" value="${c.complaint_id}">
                                <select name="status" class="update-select">
                                    <option value="1">Pending</option>
                                    <option value="2">In Progress</option>
                                    <option value="3">Resolved</option>
                                    <option value="4">Rejected</option>
                                </select>
                                <input type="text" name="remarks" class="update-remarks" placeholder="Remarks" required>
                                <button type="submit" class="btn btn-primary btn-small">Save</button>
                            </form>
                        </td>
                    </tr>
                </c:forEach>
                </tbody>
            </table>
        </div>
    </div>

</div>

<!-- MODAL -->
<div id="hodModal">
    <div class="modal-box">
        <h3>Complaint Details</h3>

        <div class="modal-row"><b>ID:</b> <span id="m_id"></span></div>
        <div class="modal-row"><b>Roll:</b> <span id="m_roll"></span></div>
        <div class="modal-row"><b>Faculty:</b> <span id="m_faculty"></span></div>
        <div class="modal-row"><b>Branch:</b> <span id="m_branch"></span></div>
        <div class="modal-row"><b>Semester:</b> <span id="m_sem"></span></div>

        <div class="modal-row"><b>Description:</b></div>
        <div class="modal-desc" id="m_text"></div>

        <div class="modal-footer">
            <button class="btn btn-close" type="button" onclick="closeModal()">Close</button>
        </div>
    </div>
</div>

<script>
    function openModal(btn) {
        const d = btn.dataset;
        document.getElementById("m_id").innerText = d.id;
        document.getElementById("m_roll").innerText = d.roll;
        document.getElementById("m_faculty").innerText = d.faculty;
        document.getElementById("m_branch").innerText = d.branch;
        document.getElementById("m_sem").innerText = d.sem;
        document.getElementById("m_text").innerText = d.text;

        document.getElementById("hodModal").style.display = "flex";
    }

    function closeModal() {
        document.getElementById("hodModal").style.display = "none";
    }
</script>

</body>
</html>
  