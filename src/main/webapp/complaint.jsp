<%@page import="com.complaint.DAO.ComplaintCategoryDAO"%>
<%@page import="com.complaint.DAO.CourseDAO"%>
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    <%@ page import="java.util.List" %>
<%@ page import="com.complaint.model.Course" %>
<%@ page import="com.complaint.model.ComplaintCategory" %>

    
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>Staff Complaint Form</title>
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">


<style>
:root {
    --bg: #eef3ff;
    --card-bg: rgba(255,255,255,0.8);
    --text: #1d2d50;
    --primary: #0b63ff;
    --border: #c7d2fe;
}

*{margin:0;padding:0;box-sizing:border-box;font-family:'Segoe UI',sans-serif;}

body {
    background: var(--bg);
    background-image: url('https://www.transparenttextures.com/patterns/cubes.png');
    display:flex;
    justify-content:center;
    padding:40px 0;
}

.complaint-box {
    width: 70%;
    background: var(--card-bg);
    backdrop-filter: blur(20px);
    border-radius: 18px;
    padding:40px;
    box-shadow:0 0 35px rgba(0,0,0,.08);
    animation:fadeIn .5s ease-in-out;
}

@keyframes fadeIn { from {opacity:0; transform:translateY(20px);} to {opacity:1; transform:translateY(0);} }

h2{
    text-align:center;
    color:var(--primary);
    margin-bottom:25px;
    font-size:30px;
    font-weight:800;
}

.section-title {
    font-size:18px;
    font-weight:700;
    color:var(--text);
    margin:25px 0 10px;
}

.two-column {
    display:grid;
    grid-template-columns:repeat(auto-fit,minmax(240px,1fr));
    gap:18px;
}

.field{
    display:flex;
    flex-direction:column;
    gap:6px;
}
label{
    font-weight:600;
    font-size:14px;
    color:#3d4c63;
}
input,select,textarea{
    width:100%;
    padding:11px 14px;
    border:1.7px solid var(--border);
    border-radius:8px;
    outline:none;
    font-size:14px;
    transition:.25s;
}
input:focus,select:focus,textarea:focus{
    border-color:var(--primary);
    box-shadow:0 0 0 3px rgba(11,99,255,.18);
}

textarea{
    height:110px;
    resize:none;
}

.submit-btn{
    width:100%;
    padding:14px;
    margin-top:25px;
    font-size:16px;
    font-weight:700;
    border:none;
    border-radius:10px;
    background:var(--primary);
    color:#fff;
    cursor:pointer;
    transition:.25s;
}
.submit-btn:hover{
    transform:translateY(-3px);
    box-shadow:0 8px 15px rgba(11,99,255,.25);
}

/* Anonymously */
.anon-check {
    margin-top:10px;
}

/* Success Message */
.success{
    background:#d9ffdc;
    border-left:5px solid #1e9b33;
    padding:10px;
    margin-top:12px;
    border-radius:6px;
    color:#064a0a;
}
</style>

<style>
.rocket-launch {
    height: 150px;
    display:flex;
    align-items:flex-start;
    justify-content:center;
    overflow:hidden;
}
.rocket {
    font-size: 60px;
    position: relative;
    animation: idleBounce 1s infinite ease-in-out;
}

.progress-bar {
    width: 240px;
    height: 10px;
    background: #cfcfcf;
    margin-top: 12px;
    border-radius: 10px;
    overflow:hidden;
}
.progress {
    width: 0%;
    height: 100%;
    background: linear-gradient(90deg, #ff7b00, #ffda00);
    transition: width 0.25s linear;
}

.loader-text {
    color:white;
    margin-top:12px;
    font-size:17px;
    font-weight:700;
}

@keyframes idleBounce {
    0% { transform: translateY(0); }
    50% { transform: translateY(-8px); }
    100% { transform: translateY(0); }
}

@keyframes rocketFly {
    0% { transform: translateY(0) scale(1); }
    100% { transform: translateY(-250px) scale(1.3); }
}
</style>

</head>



<body>
<%
    List<Course> courseList = CourseDAO.getAllCourses();
    List<ComplaintCategory> categoryList = ComplaintCategoryDAO.getAllCategories();
    String ctx = request.getContextPath();
%>


<div class="complaint-box">

<h2><i class="fa-solid fa-pen-fancy"></i> Staff Complaint Form</h2>

<form action="<%=ctx%>/complaintServlet" method="post" id="complaintForm">

    <div class="section-title"><i class="fa-solid fa-user"></i> Student Details</div>
    <div class="two-column">
        <div class="field"><label>Name</label><input type="text" name="name" placeholder="Enter Name Here" required></div>
        <div class="field"><label>Roll Number</label><input type="text" name="Roll" placeholder="Enter Roll Number Here"required></div>
        <div class="field"><label>Phone Number</label><input type="number" name="Phone" placeholder="Enter Phone Number Here" required></div>
        <div class="field"><label>Email</label><input type="email" name="Email" placeholder="Enter Email Here" required></div>
    </div>

    <div class="section-title"><i class="fa-solid fa-graduation-cap"></i> Academic Details</div>
    <div class="two-column">
        <div class="field">
            <label>Select Course</label>
            <select name="Course" id="courseDrop" required>
                <option value="">Select Course</option>
                <% 
                for(Course c : courseList){ %>
                    <option value="<%=c.getCourse_id()%>"><%=c.getCourse_name()%></option>
                <% } %>
            </select>
        </div>

        <div class="field">
            <label>Select Branch</label>
            <select name="Branch" id="branchDrop" required>
                <option value="">Select Branch</option>
            </select>
        </div>

        <div class="field">
            <label>Select Semester</label>
            <select name="Semester" id="semesterDrop" required>
                <option value="">Select Semester</option>
            </select>
        </div>

        <div class="field">
            <label>Select Faculty</label>
            <select name="faculty" id="facultyDrop" required>
                <option value="">Select Faculty</option>
            </select>
        </div>
    </div>

    <div class="section-title"><i class="fa-solid fa-file-pen"></i> Complaint Details</div>

    <div class="field">
        <label>Select Category</label>
        <select name="Category" required>
            <option value="">Select Category</option>
            <% for(ComplaintCategory cc : categoryList){ %>
                <option value="<%=cc.getCategory_id()%>"><%=cc.getCategory_name()%></option>
            <% } %>
        </select>
    </div>

    <div class="field">
        <label>Your Complaint</label>
        <textarea name="ComplaintText" required></textarea>
    </div>

    <label class="anon-check">
        <input type="checkbox" name="anonymous"> Submit Anonymously
    </label>

   <button type="submit" class="submit-btn">
        <i class="fa-solid fa-paper-plane"></i> Submit Complaint
    </button> 
    
    
 
 
    <% if(request.getAttribute("msg") != null){ %>
        <div class="success"><%= request.getAttribute("msg") %></div>
    <% } %>

</form>
</div>
<div id="loaderContainer" style="
    display:none;
    position:fixed;
    top:0; left:0;
    width:100%; height:100%;
    background:rgba(0,0,0,0.55);
    backdrop-filter:blur(4px);
    display:fixed;
    justify-content:center;
    align-items:center;
    flex-direction:column;
    z-index:9999;
">

    <div class="rocket-launch">
        <div class="rocket">🚀</div>
    </div>

    <div class="progress-bar">
        <div class="progress"></div>
    </div>

    <p class="loader-text">Preparing Launch...</p>
</div>


<script>
(function(){
    const ctx = '<%= ctx %>';

    // utility to set options
    function setOptions(selectEl, list, textKey, valKey, placeholder) {
        selectEl.innerHTML = `<option value="">${placeholder}</option>`;
        list.forEach(item => {
            const opt = document.createElement('option');
            opt.value = item[valKey];
            opt.text = item[textKey];
            selectEl.appendChild(opt);
        });
    }

    // fetch helper
    function fetchJson(url){
        return fetch(url, {cache: "no-store"})
            .then(r => {
                if(!r.ok) throw new Error('Network response not ok: ' + r.status);
                return r.json();
            });
    }

    // load branches when course selected
    const courseDrop = document.getElementById('courseDrop');
    const branchDrop = document.getElementById('branchDrop');
    const semesterDrop = document.getElementById('semesterDrop');
    const facultyDrop = document.getElementById('facultyDrop');

    courseDrop.addEventListener('change', function(){
        const courseId = this.value;
        if(!courseId){
            setOptions(branchDrop, [], 'name', 'id', 'Select Branch');
            setOptions(semesterDrop, [], 'sem', 'id', 'Select Semester');
            setOptions(facultyDrop, [], 'name', 'id', 'Select Faculty');
            return;
        }

        // 1) branches
        fetchJson(ctx + '/GetBranches?courseId=' + encodeURIComponent(courseId))
            .then(data => {
                // expecting array of {id, name}
                setOptions(branchDrop, data, 'name', 'id', 'Select Branch');
                // reset faculty
                setOptions(facultyDrop, [], 'name', 'id', 'Select Faculty');
            })
            .catch(e => {
                console.error('GetBranches error:', e);
                setOptions(branchDrop, [], 'name', 'id', 'Select Branch');
            });

        // 2) semesters
        fetchJson(ctx + '/GetSemesterServlet?courseId=' + encodeURIComponent(courseId))
            .then(data => {
                // expecting array of {id, sem}
                setOptions(semesterDrop, data, 'sem', 'id', 'Select Semester');
            })
            .catch(e => {
                console.error('GetSemesterServlet error:', e);
                setOptions(semesterDrop, [], 'sem', 'id', 'Select Semester');
            });
    });

    // load faculty when branch selected
    branchDrop.addEventListener('change', function(){
        const branchId = this.value;
        if(!branchId){
            setOptions(facultyDrop, [], 'name', 'id', 'Select Faculty');
            return;
        }
        fetchJson(ctx + '/GetFacultyServlet?branchId=' + encodeURIComponent(branchId))
            .then(data => {
                // expecting array of {id, name}
                setOptions(facultyDrop, data, 'name', 'id', 'Select Faculty');
            })
            .catch(e => {
                console.error('GetFacultyServlet error:', e);
                setOptions(facultyDrop, [], 'name', 'id', 'Select Faculty');
            });
    });

    // Prevent full page reloads on change (not needed but safe)
 
})();
</script>
<!-- <script>
document.getElementById("complaintForm").addEventListener("submit", function(e) {
    
    // Stop immediate form submission
    e.preventDefault();

    // Disable submit button (avoid duplicate spam)
    const btn = this.querySelector(".submit-btn");
    btn.disabled = true;

    // Show loader
    document.getElementById("loaderContainer").style.display = "flex";

    // Submit form after loader becomes visible
    setTimeout(() => {
        this.submit();
    }, 400); // Delay so animation is visible
});
</script> -->
<!-- <script>
document.getElementById("complaintForm").addEventListener("submit", function(e) {
    e.preventDefault();

    const form = this;
    const btn = form.querySelector(".submit-btn");
    btn.disabled = true;

    if (!form.checkValidity()) {
        form.reportValidity();
        btn.disabled = false;
        return;
    }

    const loader = document.getElementById("loaderContainer");
    const rocket = loader.querySelector(".rocket");
    const progress = loader.querySelector(".progress");
    const text = loader.querySelector(".loader-text");

    loader.style.display = "flex";

    let percent = 0;
    let stopped = false;

    text.innerText = "Preparing Launch...";

    const interval = setInterval(() => {
        if(stopped) return;

        percent += Math.floor(Math.random() * 5) + 1; // slow steady loading
        if (percent > 95) percent = 95; // 🚫 don't finish yet

        progress.style.width = percent + "%";

        if(percent > 60) text.innerText = "Fueling Rocket...";

    }, 250);

    // 🚀 Submit form AFTER loader appears & keep animating
    setTimeout(() => {
        stopped = true;
        clearInterval(interval);

        text.innerText = "Launching...";

        rocket.style.animation = "rocketFly 1s ease-in-out forwards";

        // give rocket time to fly THEN submit
        setTimeout(() => {
            form.submit();
        }, 900);

    }, 2000); // Only delay rocket launch by 2 sec, not redirect
});
</script> -->
<script>
document.getElementById("complaintForm").addEventListener("submit", function(e) {
    e.preventDefault();

    const form = this;
    const btn = form.querySelector(".submit-btn");

    if (!form.checkValidity()) {
        form.reportValidity();
        return;
    }

    btn.disabled = true;
    document.getElementById("loaderContainer").style.display = "flex";

    // Submit IMMEDIATELY — let rocket run while server processes
    form.submit();
});
</script>










</body>
</html>