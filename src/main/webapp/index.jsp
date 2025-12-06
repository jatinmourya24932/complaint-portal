<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
 <!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <title>Student Complaint Portal – SDITS</title>
  <meta name="viewport" content="width=device-width, initial-scale=1.0" />

  <!-- Google Font -->
  <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&display=swap" rel="stylesheet">
  <!-- Icons -->
  <link rel="stylesheet"
        href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css"/>

  <style>
    :root {
      --primary: #2563eb;
      --primary-dark: #1d4ed8;
      --bg: #f3f5ff;
      --text: #0f172a;
      --muted: #6b7280;
      --card: #ffffff;
      --nav-height: 64px;
    }

    * {
      box-sizing: border-box;
      margin: 0;
      padding: 0;
    }

    body {
      font-family: "Poppins", system-ui, -apple-system, BlinkMacSystemFont, "Segoe UI", sans-serif;
      background: var(--bg);
      color: var(--text);
    }

    a {
      text-decoration: none;
      color: inherit;
    }

    /* NAVBAR */
    .navbar {
      height: var(--nav-height);
      background: #0b63ff;
      color: #fff;
      display: flex;
      align-items: center;
      justify-content: space-between;
      padding: 0 8%;
      position: sticky;
      top: 0;
      z-index: 20;
      box-shadow: 0 4px 18px rgba(15, 23, 42, 0.25);
    }

    .nav-left {
      display: flex;
      align-items: center;
      gap: 10px;
      font-weight: 700;
      font-size: 16px;
    }

    .nav-logo {
      width: 32px;
      height: 32px;
      border-radius: 10px;
      background: #fff;
      display: flex;
      align-items: center;
      justify-content: center;
      color: #0b63ff;
      font-weight: 800;
      box-shadow: 0 3px 10px rgba(15, 23, 42, 0.3);
    }

    .nav-links {
      display: flex;
      align-items: center;
      gap: 18px;
      font-size: 14px;
      font-weight: 500;
    }

    .nav-links a {
      position: relative;
      padding-bottom: 2px;
    }

    .nav-links a::after {
      content: "";
      position: absolute;
      left: 0;
      bottom: -4px;
      width: 0;
      height: 2px;
      background: #fff;
      transition: width 0.2s;
    }

    .nav-links a:hover::after {
      width: 100%;
    }

    .nav-right {
      display: flex;
      align-items: center;
      gap: 10px;
    }

    .nav-login {
       padding: 6px 16px;
      background: #fff;
      color: #0b63ff;
      font-size: 13px;
      font-weight: 600;
      border-radius: 999px;
      border: none;
      cursor: pointer;
      box-shadow: 0 6px 16px rgba(15, 23, 42, 0.25);
      transition: transform 0.15s, box-shadow 0.15s; 
     
    }

    .nav-login:hover {
     
      transform:translateY(-4px);
      box-shadow:0 0 20px rgba(43,78,255,0.5);
    }

    /* HERO */
    .hero {
      display: grid;
      grid-template-columns: minmax(0, 1.4fr) minmax(0, 1fr);
      align-items: center;
      gap: 40px;
      padding: 52px 8% 40px;
    }

    .hero-left small {
      text-transform: uppercase;
      letter-spacing: 0.1em;
      color: var(--primary);
      font-weight: 600;
      font-size: 11px;
      background: rgba(37, 99, 235, 0.08);
      padding: 4px 10px;
      border-radius: 999px;
    }

    .hero-left h1 {
      margin-top: 12px;
      font-size: 40px;
      line-height: 1.1;
      font-weight: 800;
      color: #111827;
    }

    .hero-left h1 span {
      color: var(--primary);
    }

    .hero-left p {
      margin-top: 10px;
      font-size: 15px;
      color: var(--muted);
      max-width: 520px;
    }

    .hero-actions {
      margin-top: 22px;
      display: flex;
      align-items: center;
      gap: 14px;
    }

    .btn-primary {
      padding: 11px 22px;
      border-radius: 999px;
      background: var(--primary);
      border: none;
      color: #fff;
      font-weight: 600;
      font-size: 14px;
      cursor: pointer;
      display: inline-flex;
      align-items: center;
      gap: 6px;
      box-shadow: 0 10px 24px rgba(37, 99, 235, 0.4);
      transition: transform 0.15s, box-shadow 0.15s, background 0.15s;
    }

    .btn-primary:hover {
      background: var(--primary-dark);
      transform: translateY(-1px);
      box-shadow: 0 14px 28px rgba(37, 99, 235, 0.55);
    }

    .btn-ghost {
      padding: 10px 16px;
      border-radius: 999px;
      border: 1px solid rgba(148, 163, 184, 0.7);
      background: transparent;
      color: #111827;
      font-size: 13px;
      font-weight: 500;
      cursor: pointer;
      display: inline-flex;
      align-items: center;
      gap: 6px;
      transition: background 0.15s, border-color 0.15s;
    }

    .btn-ghost:hover {
      background: rgba(148, 163, 184, 0.08);
      border-color: var(--primary);
    }

    .hero-stats {
      margin-top: 20px;
      display: flex;
      flex-wrap: wrap;
      gap: 16px;
      font-size: 12px;
      color: var(--muted);
    }

    .hero-stat-pill {
      padding: 6px 10px;
      background: #ffffff;
      border-radius: 999px;
      display: inline-flex;
      align-items: center;
      gap: 6px;
      box-shadow: 0 4px 12px rgba(15, 23, 42, 0.08);
    }

    .hero-right {
      display: flex;
      justify-content: center;
    }

    .hero-card {
      width: 100%;
      max-width: 360px;
      background: linear-gradient(145deg, #ffffff, #e5edff);
      border-radius: 20px;
      padding: 20px 18px;
      box-shadow: 0 16px 40px rgba(15, 23, 42, 0.25);
      position: relative;
      overflow: hidden;
    }

    .hero-card::before {
      content: "";
      position: absolute;
      width: 160px;
      height: 160px;
      background: radial-gradient(circle at center, rgba(59, 130, 246, 0.3), transparent 65%);
      top: -40px;
      right: -40px;
      opacity: 0.7;
    }

    .hero-card-header {
      display: flex;
      align-items: center;
      justify-content: space-between;
      margin-bottom: 10px;
    }

    .hero-card-header span {
      font-size: 13px;
      font-weight: 600;
      color: #111827;
    }

    .hero-card-pill {
      font-size: 11px;
      padding: 4px 9px;
      border-radius: 999px;
      background: rgba(34, 197, 94, 0.08);
      color: #16a34a;
      font-weight: 600;
    }

    .hero-card-body {
      margin-top: 8px;
      font-size: 12px;
      color: #374151;
    }

    .hero-card-footer {
      margin-top: 16px;
      display: flex;
      justify-content: space-between;
      font-size: 11px;
      color: #4b5563;
    }

    .status-dot {
      width: 8px;
      height: 8px;
      border-radius: 999px;
      background: #22c55e;
    }

    /* FEATURES */
    .section {
      padding: 32px 8% 40px;
    }

    .section h2 {
      font-size: 22px;
      margin-bottom: 6px;
    }

    .section p.section-subtitle {
      font-size: 13px;
      color: var(--muted);
    }

    .features-grid {
      margin-top: 24px;
      display: grid;
      grid-template-columns: repeat(auto-fit, minmax(230px, 1fr));
      gap: 22px;
    }

    .feature-card {
      background: var(--card);
      border-radius: 14px;
      padding: 18px 18px 20px;
      box-shadow: 0 8px 18px rgba(15, 23, 42, 0.06);
      border: 1px solid rgba(226, 232, 240, 0.9);
      transition: transform 0.18s, box-shadow 0.18s, border-color 0.18s;
    }

    .feature-card:hover {
      transform: translateY(-4px);
      border-color: rgba(37, 99, 235, 0.35);
      box-shadow: 0 16px 30px rgba(15, 23, 42, 0.12);
    }

    .feature-icon {
      width: 36px;
      height: 36px;
      border-radius: 12px;
      display: flex;
      align-items: center;
      justify-content: center;
      margin-bottom: 10px;
      color: #fff;
      font-size: 18px;
      background: linear-gradient(135deg, #2563eb, #4f46e5);
    }

    .feature-card h3 {
      font-size: 16px;
      margin-bottom: 5px;
    }

    .feature-card p {
      font-size: 13px;
      color: var(--muted);
    }

    /* FOOTER */
    footer {
      margin-top: 30px;
      padding: 18px 8% 20px;
      background: #0f172a;
      color: #e5e7eb;
      display: flex;
      align-items: center;
      justify-content: space-between;
      font-size: 12px;
      flex-wrap: wrap;
      gap: 8px;
    }

    footer .footer-links a {
      margin-left: 12px;
      color: #a5b4fc;
      font-size: 12px;
    }

    footer .footer-links a:hover {
      color: #fff;
    }

    /* SCROLL TO TOP BUTTON */
    .scroll-top {
      position: fixed;
      right: 18px;
      bottom: 18px;
      width: 34px;
      height: 34px;
      border-radius: 999px;
      background: var(--primary);
      color: #fff;
      border: none;
      display: flex;
      align-items: center;
      justify-content: center;
      cursor: pointer;
      font-size: 15px;
      box-shadow: 0 10px 25px rgba(37, 99, 235, 0.55);
      opacity: 0;
      transform: translateY(8px);
      pointer-events: none;
      transition: opacity 0.2s, transform 0.2s;
    }

    .scroll-top.visible {
      opacity: 1;
      pointer-events: auto;
      transform: translateY(0);
    }

    /* RESPONSIVE */
    @media (max-width: 900px) {
      .hero {
        grid-template-columns: 1fr;
        padding-top: 28px;
      }
      .hero-right {
        order: -1;
      }
      .hero-left h1 {
        font-size: 32px;
      }
    }

    @media (max-width: 720px) {
      .navbar {
        padding: 0 16px;
      }
      .nav-links {
        display: none; /* keep it simple – no mobile menu right now */
      }
      .hero {
        padding: 24px 16px 28px;
      }
      .section {
        padding: 24px 16px 28px;
      }
      footer {
        padding: 16px;
      }
    }
  </style>
</head>
<body>

  <!-- NAVBAR -->
  <header class="navbar">
    <div class="nav-left">
      <div class="nav-logo">SP</div>
      <div>SDITS Complaint Portal</div>
    </div>

    <nav class="nav-links">
      <a href="<%=request.getContextPath()%>/home">Home</a>
      <a href="#features">Features</a>
      <a href="#how">How it Works</a>
      <a href="#contact">Contact</a>
      <a href="<%=request.getContextPath()%>/about">About</a>
      <a href="<%=request.getContextPath()%>/help">Help</a>
    </nav>

    <div class="nav-right">
     <a href="login.html"> <button class="nav-login">
        Login
      </button></a>
    </div>
  </header>

  <!-- HERO -->
  <section class="hero">
    <div class="hero-left">
      <small>SDITS · Official Platform</small>
      <h1>Student <span>Complaint Portal</span></h1>
      <p>
        A secure and transparent system where students can raise issues, track status
        and get faster responses from faculty and HODs.
      </p>

      <div class="hero-actions">
       <a href="<%=request.getContextPath()%>/complaint"> <button class="btn-primary">
          <i class="fa-solid fa-file-circle-plus"></i>
          File a Complaint
        </button></a>
       <a href="<%=request.getContextPath()%>/track"> <button class="btn-ghost">
          <i class="fa-solid fa-location-crosshairs"></i>
          Track Complaint
        </button></a>
      </div>

      <div class="hero-stats">
        <div class="hero-stat-pill">
          <div class="status-dot"></div>
          Live: Portal Active
        </div>
        <div class="hero-stat-pill">
          <i class="fa-solid fa-user-graduate"></i> Students Covered: 1000+
        </div>
        <div class="hero-stat-pill">
          <i class="fa-solid fa-clipboard-check"></i> Complaints Resolved: 90%+
        </div>
      </div>
    </div>

    <div class="hero-right">
      <div class="hero-card">
        <div class="hero-card-header">
          <span>Latest Complaint</span>
          <span class="hero-card-pill">
            <i class="fa-solid fa-circle-dot"></i> Pending Review
          </span>
        </div>
        <div class="hero-card-body">
          <p><strong>Category:</strong> Classroom Infrastructure</p>
          <p><strong>Issue:</strong> Projector not working in CSE Lab – 3.</p>
        </div>
        <div class="hero-card-footer">
          <span><i class="fa-regular fa-clock"></i> Submitted: 5 mins ago</span>
          <span><i class="fa-solid fa-user-tie"></i> HOD: CSE</span>
        </div>
      </div>
    </div>
  </section>

  <!-- FEATURES -->
  <section class="section" id="features">
    <h2>Why use this portal?</h2>
    <p class="section-subtitle">Simple flow for students, powerful tools for faculty and HOD.</p>

    <div class="features-grid">
      <div class="feature-card">
        <div class="feature-icon">
          <i class="fa-solid fa-user-lock"></i>
        </div>
        <h3>Secure & Anonymous</h3>
        <p>Students can submit complaints with or without revealing identity, depending on issue type.</p>
      </div>

      <div class="feature-card">
        <div class="feature-icon">
          <i class="fa-solid fa-layer-group"></i>
        </div>
        <h3>Multi-Level Workflow</h3>
        <p>Complaints move from Student → Faculty → HOD with clear status at each stage.</p>
      </div>

      <div class="feature-card">
        <div class="feature-icon">
          <i class="fa-solid fa-gauge-high"></i>
        </div>
        <h3>Live Tracking</h3>
        <p>Unique tracking ID lets students check real-time progress without visiting office.</p>
      </div>

      <div class="feature-card">
        <div class="feature-icon">
          <i class="fa-solid fa-chart-bar"></i>
        </div>
        <h3>Analytics for College</h3>
        <p>Admin/HOD can see which category has maximum complaints and improve that area.</p>
      </div>
    </div>
  </section>

  <!-- HOW IT WORKS -->
  <section class="section" id="how">
    <h2>How it works</h2>
    <p class="section-subtitle">Three-step flow so students don’t get lost in process.</p>

    <div class="features-grid">
      <div class="feature-card">
        <div class="feature-icon">
          <i class="fa-solid fa-1"></i>
        </div>
        <h3>Register</h3>
        <p>Login using your college ID, fill complaint details with category & semester.</p>
      </div>

      <div class="feature-card">
        <div class="feature-icon">
          <i class="fa-solid fa-2"></i>
        </div>
        <h3>Forward & Review</h3>
        <p>Complaint automatically goes to concerned faculty/HOD based on branch.</p>
      </div>

      <div class="feature-card">
        <div class="feature-icon">
          <i class="fa-solid fa-3"></i>
        </div>
        <h3>Resolution</h3>
        <p>HOD updates action taken and student can see final status in their dashboard.</p>
      </div>
    </div>
  </section>

  <!-- CONTACT / FOOTER -->
  <footer id="contact">
    <div>© 2025 SDITS Complaint Portal · All Rights Reserved</div>
    <div class="footer-links">
      <a href="About.jsp" target="_blank">About</a>
      <a href="Help.jsp" target="_blank">Help</a>
      <a href="#" onclick="alert('In project: open Contact.jsp')">Contact</a>
    </div>
  </footer>

  <!-- SCROLL TO TOP -->
  <button class="scroll-top" id="scrollTopBtn">
    <i class="fa-solid fa-arrow-up"></i>
  </button>

  <script>
    // Scroll-top button logic
    const scrollBtn = document.getElementById('scrollTopBtn');
    window.addEventListener('scroll', () => {
      if (window.scrollY > 200) {
        scrollBtn.classList.add('visible');
      } else {
        scrollBtn.classList.remove('visible');
      }
    });

    scrollBtn.addEventListener('click', () => {
      window.scrollTo({ top: 0, behavior: 'smooth' });
    });
  </script>
</body>
</html>
 
<!-- <!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  <title>SDITS | Student Complaint Portal</title>
  <link rel="stylesheet" href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;600;700&display=swap">
  <style>
    *{margin:0;padding:0;box-sizing:border-box;font-family:'Poppins',sans-serif;}

    body{
      background:#f0f4ff;
      color:#222;
      overflow-x:hidden;
    }

    header{
      width:100%;
      padding:20px;
      background:white;
      box-shadow:0 2px 10px rgba(0,0,0,0.1);
      position:sticky;
      top:0;
      z-index:100;
    }
    header h2{
      text-align:center;
      color:#2b4eff;
      font-weight:700;
      font-size:22px;
    }

    .hero{
      padding:100px 30px;
      text-align:center;
      animation:fadeIn 1.2s ease;
    }

    .hero h1{
      font-size:48px;
      font-weight:700;
      background:linear-gradient(90deg,#2b4eff,#00aaff);
      -webkit-background-clip:text;
      -webkit-text-fill-color:transparent;
    }
    .hero p{
      margin-top:10px;
      font-size:18px;
      color:#555;
    }
    .btn-main{
      margin-top:40px;
      padding:15px 40px;
      font-size:18px;
      cursor:pointer;
      background:#2b4eff;
      border:none;
      border-radius:10px;
      color:white;
      font-weight:600;
      transition:0.3s;
    }
    .btn-main:hover{
      transform:translateY(-4px);
      box-shadow:0 0 20px rgba(43,78,255,0.5);
    }

    .card-section{
      margin-top:60px;
      display:flex;
      justify-content:center;
      gap:30px;
      flex-wrap:wrap;
      padding-bottom:80px;
      animation:fadeUp 1s ease;
    }

    .card{
      width:300px;
      padding:25px;
      background:white;
      border-radius:18px;
      box-shadow:0 6px 20px rgba(0,0,0,0.1);
      transition:0.3s;
      cursor:pointer;
      text-align:center; /* ensure content stays centered */
    }
    .card:hover{
      transform:translateY(-8px);
      box-shadow:0 10px 30px rgba(0,0,0,0.15);
    }

    @keyframes fadeIn{
      from{opacity:0;transform:translateY(30px);}
      to{opacity:1;transform:translateY(0);}
    }
    @keyframes fadeUp{
      from{opacity:0;transform:translateY(60px);}
      to{opacity:1;transform:translateY(0);}
    }

    footer{
      text-align:center;
      padding:30px;
      font-size:14px;
      color:#666;
      margin-top:40px;
    }

    /* 📱 Responsive adjustments */
    @media (max-width:768px){
      header h2{
        font-size:18px;
        line-height:1.4;
      }
      .hero{
        padding:60px 20px;
      }
      .hero h1{
        font-size:32px;
      }
      .hero p{
        font-size:16px;
      }
      .btn-main{
        width:80%;
        max-width:280px;
      }
      .card{
        width:90%;
        max-width:320px;
      }
    }
  </style>
</head>

</html>
     -->