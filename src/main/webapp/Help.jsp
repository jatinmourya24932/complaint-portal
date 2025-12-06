<%@ page language="java" contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8"%>
<%@ include file="navbar.html" %>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>Help & Support — Complaint Portal</title>
<link rel="stylesheet" href="pages.css">
<link rel="stylesheet"
 href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css">
</head>
<body class="pages">

<section class="hero secondary">
    <div class="hero-content">
        <h1><i class="fa-solid fa-headset"></i> Help & Support</h1>
        <p>We are here to assist you anytime</p>
    </div>
</section>

<div class="container">

    <h3><i class="fa-solid fa-file-circle-plus"></i> Submitting a Complaint</h3>
    <ol>
        <li>Login using your college credentials</li>
        <li>Click on <b>"Register Complaint"</b></li>
        <li>Choose correct category, semester & branch</li>
        <li>Write a clear and valid issue</li>
        <li>Submit & track response in dashboard</li>
    </ol>

    <h3><i class="fa-solid fa-flag"></i> Status Meaning</h3>
    <ul class="status-list">
        <li><span class="badge pending">Pending</span> → Complaint received</li>
        <li><span class="badge progress">In Progress</span> → Action going on</li>
        <li><span class="badge resolved">Resolved</span> → Issue fixed successfully</li>
        <li><span class="badge rejected">Rejected</span> → Invalid/wrong information</li>
    </ul>

    <h3><i class="fa-solid fa-envelope"></i> Contact Support</h3>
    <p>Email us at: <b>support@sdits.edu</b></p>

    <div class="made-by">Always improving for better campus life.</div>
</div>

</body>
</html>
