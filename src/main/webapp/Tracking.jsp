<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ include file="navbar.html" %>
<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<title>Track Complaint</title>
<link rel="stylesheet" href="https://fonts.googleapis.com/css2?family=Poppins:wght@400;600;700&display=swap">
<style>
  * {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
    font-family: 'Poppins', sans-serif;
  }

  body {
    background: linear-gradient(135deg, #e0f7fa, #f1f8ff);
    min-height: 100vh;
    padding-top: 100px;
    position: relative;
    overflow-x: hidden;
  }

  /* 🔝 Fixed Navbar */
  nav {
    position: fixed;
    top: 0;
    width: 100%;
    background: rgba(255, 255, 255, 0.85);
    backdrop-filter: blur(10px);
    box-shadow: 0 4px 12px rgba(0, 0, 0, 0.1);
    z-index: 1000;
  }

  /* 🌈 Floating Background Blobs */
  body::before, body::after {
    content: '';
    position: absolute;
    border-radius: 50%;
    z-index: 0;
    opacity: 0.2;
    animation: float 6s ease-in-out infinite;
  }

  body::before {
    width: 200px;
    height: 200px;
    background: #2b4eff;
    top: 10%;
    left: -60px;
  }

  body::after {
    width: 300px;
    height: 300px;
    background: #00aaff;
    bottom: 5%;
    right: -80px;
    animation-delay: 2s;
  }

  @keyframes float {
    0%, 100% { transform: translateY(0); }
    50% { transform: translateY(-20px); }
  }

  .track-box {
    width: 100%;
    max-width: 480px;
    background: rgba(255, 255, 255, 0.95);
    padding: 30px;
    border-radius: 16px;
    box-shadow: 0 8px 25px rgba(0, 0, 0, 0.15);
    backdrop-filter: blur(10px);
    animation: fadeIn 1s ease;
    margin: auto;
    position: relative;
    z-index: 1;
  }

  h2 {
    text-align: center;
    margin-bottom: 25px;
    font-weight: 700;
    color: #2b4eff;
    letter-spacing: 1px;
  }

  label {
    font-weight: 600;
    display: block;
    margin-bottom: 8px;
    color: #333;
  }

  input[type=text] {
    width: 100%;
    padding: 12px;
    border: 1px solid #ccc;
    border-radius: 8px;
    font-size: 16px;
    transition: 0.3s;
  }

  input[type=text]:focus {
    border-color: #2b4eff;
    outline: none;
    box-shadow: 0 0 8px rgba(43, 78, 255, 0.3);
  }

  button {
    width: 100%;
    margin-top: 20px;
    padding: 12px;
    background: linear-gradient(90deg, #2b4eff, #00aaff);
    color: white;
    border: none;
    border-radius: 8px;
    cursor: pointer;
    font-size: 16px;
    font-weight: 600;
    transition: 0.3s;
  }

  button:hover {
    transform: translateY(-3px);
    box-shadow: 0 6px 15px rgba(43, 78, 255, 0.4);
  }

  .result-box {
    margin-top: 25px;
    padding: 18px;
    background: #e9ffe9;
    border-left: 5px solid #28a745;
    border-radius: 8px;
    font-weight: 500;
    color: #2d572c;
    animation: fadeUp 0.8s ease;
  }

  @keyframes fadeIn {
    from { opacity: 0; transform: translateY(30px); }
    to { opacity: 1; transform: translateY(0); }
  }

  @keyframes fadeUp {
    from { opacity: 0; transform: translateY(40px); }
    to { opacity: 1; transform: translateY(0); }
  }

  /* 📱 Responsive */
  @media(max-width:600px) {
    body { padding-top: 80px; }
    .track-box { padding: 20px; }
    h2 { font-size: 22px; }
    input[type=text], button { font-size: 15px; }
  }
</style>
</head>
<body class="Tracking-page">

<div class="track-box">
  <h2>Track Your Complaint</h2>

  <form action="TrackComplaint" method="post">
    <label>Enter Tracking ID</label>
    <input type="text" name="tracking" placeholder="CMP-123456..." required>
    <button type="submit">Check Status</button>
  </form>

  <% 
    String msg = (String) request.getAttribute("msg");
    if(msg != null){
  %>
    <div class="result-box">
      <%= msg %>
    </div>
  <% } %>
</div>

</body>
</html>
