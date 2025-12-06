<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0"/>
  <title>SDITS Portal — Animated Login</title>
  <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;600;800&display=swap" rel="stylesheet">
  <style>
    /* (Paste your CSS here exactly as before) */
    :root{
      --primary:#7b3fe4; --secondary:#00bcd4; --dark:#0b0c14;
      --card:#101320; --text:#e8eaf6; --muted:#9aa4b2;
    }
    *{box-sizing:border-box}
    html,body{height:100%;background:var(--dark);color:var(--text);font-family:Inter,system-ui,Segoe UI,Roboto,Arial}
    body{margin:0;overflow:hidden}
    #bg{position:fixed;inset:0;z-index:0;background:radial-gradient(1200px 600px at 20% 10%, #1a1e2e 0%, #0b0c14 60%);}
    .gradient{position:fixed;inset:-10vh;z-index:1;background:linear-gradient(135deg, rgba(123,63,228,0.15), rgba(0,188,212,0.12));filter:blur(40px);animation:flow 18s ease-in-out infinite alternate;}
    @keyframes flow {0%{transform:translate3d(0,0,0) scale(1)}50%{transform:translate3d(2vw,-2vh,0) scale(1.05)}100%{transform:translate3d(-2vw,2vh,0) scale(1)}}
    .stage{position:relative;z-index:2;height:100vh;display:grid;place-items:center;padding:24px;}
    .card{width:min(860px, 92vw);min-height:480px;background:linear-gradient(180deg, rgba(255,255,255,0.06), rgba(255,255,255,0.03));border:1px solid rgba(255,255,255,0.14);border-radius:18px;box-shadow:0 40px 80px rgba(0,0,0,0.45);backdrop-filter:blur(12px);display:grid;grid-template-columns:1.1fr 1fr;overflow:hidden;transform-style:preserve-3d;will-change:transform;}
    .card::before{content:"";position:absolute;inset:-1px;border-radius:18px;background:conic-gradient(from 180deg at 50% 50%, rgba(123,63,228,0.35), rgba(0,188,212,0.25), rgba(255,84,112,0.2), rgba(123,63,228,0.35));filter:blur(22px);opacity:0.35;pointer-events:none;}
    .brand{position:relative;padding:36px;display:flex;flex-direction:column;gap:18px;background:linear-gradient(160deg, rgba(123,63,228,0.18), rgba(0,188,212,0.08));border-right:1px solid rgba(255,255,255,0.12);}
    .logo{display:flex;align-items:center;gap:12px;font-weight:800;letter-spacing:0.3px;}
    .logo-badge{width:44px;height:44px;border-radius:12px;background:linear-gradient(135deg, var(--primary), var(--secondary));box-shadow:0 8px 24px rgba(123,63,228,0.35);}
    .brand h1{margin:8px 0 0;font-size:22px}.tag{color:var(--muted);font-size:14px;line-height:1.5}.bullets{margin-top:8px;display:grid;gap:10px}.bullet{display:flex;align-items:center;gap:10px;color:#d7dbec;font-size:14px}.bullet i{width:22px;height:22px;border-radius:6px;display:grid;place-items:center;background:rgba(123,63,228,0.25);color:#fff;font-size:12px;box-shadow:0 4px 14px rgba(123,63,228,0.28);}
    .tabs{display:flex;gap:8px;margin-top:18px}.tab{padding:10px 14px;font-weight:600;border-radius:10px;cursor:pointer;background:rgba(255,255,255,0.06);border:1px solid rgba(255,255,255,0.14);transition:transform .2s ease, background .2s ease, border .2s ease}.tab.active{background:linear-gradient(135deg, rgba(123,63,228,0.35), rgba(0,188,212,0.25));border-color:rgba(255,255,255,0.28);transform:translateY(-1px);}
    .panel{padding:36px;display:flex;flex-direction:column;justify-content:center;gap:16px}.panel h2{margin:0;font-size:24px}.role-note{color:var(--muted);font-size:13px;margin-top:-6px}
    .field{display:flex;align-items:center;gap:20px;background:rgba(255,255,255,0.06);border:1px solid rgba(255,255,255,0.14);padding:12px 14px;border-radius:12px;transition:border .2s ease, box-shadow .2s ease, background .2s ease}
    .field:focus-within{border-color:rgba(123,63,228,0.55);box-shadow:0 0 0 6px rgba(123,63,228,0.18);background:rgba(255,255,255,0.09)}.field i{color:#cfd7ff}.field input{flex:1;background:transparent;border:none;outline:none;color:var(--text);font-size:15px;letter-spacing:0.2px}
    .toggle{color:#cfd7ff;cursor:pointer;user-select:none;padding:6px 8px;border-radius:8px;transition:background .2s ease}.toggle:hover{background:rgba(255,255,255,0.08)}
    .actions{display:flex;align-items:center;gap:12px;margin-top:8px}.btn{position:relative;isolation:isolate;background:linear-gradient(135deg, var(--primary), var(--secondary));color:#fff;border:none;padding:12px 18px;border-radius:12px;font-weight:700;letter-spacing:.3px;cursor:pointer;box-shadow:0 14px 28px rgba(123,63,228,0.35);transition:transform .15s ease}.btn:hover{transform:translateY(-1px)}.btn span.ripple{position:absolute;inset:0;border-radius:inherit;overflow:hidden}.btn span.ripple::after{content:"";position:absolute;width:10px;height:10px;border-radius:999px;background:rgba(255,255,255,0.5);transform:translate(-50%,-50%) scale(0);animation:ripple .6s ease-out}@keyframes ripple{to{transform:translate(-50%,-50%) scale(16);opacity:0}}
    .link{color:#a8b3ff;font-weight:600;cursor:pointer}.link:hover{text-decoration:underline}
    .toast{position:fixed;bottom:22px;left:50%;transform:translateX(-50%) translateY(120%);background:#111522;border:1px solid rgba(255,255,255,0.12);color:#e8eaf6;padding:10px 14px;border-radius:10px;box-shadow:0 14px 30px rgba(0,0,0,.35);transition:transform .3s ease;z-index:3;font-size:14px}.toast.show{transform:translateX(-50%) translateY(0)}
    @media (max-width:900px){.card{grid-template-columns:1fr}.brand{border-right:none;border-bottom:1px solid rgba(255,255,255,0.12)}}.field{margin: 20px;}
  </style>
</head>
<body>
  <canvas id="bg"></canvas>
  <div class="gradient"></div>

  <div class="stage">
    <div class="card" id="tilt">
      <div class="brand">
        <div class="logo">
          <div class="logo-badge"></div>
          <div>SDITS Complaint Portal</div>
        </div>
        <h1>Raise your voice securely</h1>
        <div class="tag">Anonymous for teachers. Transparent for HOD. Controlled for Admin — with trust and privacy.</div>
        <div class="bullets">
          <div class="bullet"><i>✓</i>Hidden identity for teacher review</div>
          <div class="bullet"><i>✓</i>Role-based dashboards</div>
          <div class="bullet"><i>✓</i>Secure session handling</div>
        </div>

        <div class="tabs" id="tabs">
          <div class="tab active" data-role="student">Student</div>
          <div class="tab" data-role="hod">HOD</div>
          <div class="tab" data-role="teacher">Teacher</div>
          <div class="tab" data-role="admin">Admin</div>
        </div>
      </div>

      <div class="panel">
        <h2 id="title">Student login</h2>
        <div class="role-note" id="note">Use your Roll Number and password to continue.</div>

        <!-- IMPORTANT: action points to LoginServlet and will POST username,password,role -->
        <form id="form" autocomplete="off" action="LoginServlet" method="post">
          <input type="hidden" id="role" name="role" value="student">

          <div class="field">
            <i>👤</i>
            <input id="username" name="username" type="text" placeholder="Roll Number" required/>
          </div>
          <div class="field">
            <i>🔒</i>
            <input id="password" name="password" type="password" placeholder="Password" required/>
            <div class="toggle" id="togglePwd">Show</div>
          </div>

          <div class="actions">
            <button class="btn" id="loginBtn" type="submit">
              Login
              <span class="ripple"></span>
            </button>
            <div class="link" id="forgot">Forgot password?</div>
          </div>
        </form>
      </div>
    </div>
  </div>

  <div class="toast" id="toast">Please fill all fields</div>

  <script>
/* ---- Final cleaned & fixed login JS (as requested) ---- */

// DOM refs
const canvas = document.getElementById('bg');
const ctx = canvas.getContext('2d');
const card = document.getElementById('tilt');
const tabs = document.getElementById('tabs');
const title = document.getElementById('title');
const note = document.getElementById('note');
const user = document.getElementById('username');
const togglePwd = document.getElementById('togglePwd');
const pwd = document.getElementById('password');
const btn = document.getElementById('loginBtn');
const toast = document.getElementById('toast');
const form = document.getElementById('form');

// particle background
let W, H, particles;
function resize() {
  W = canvas.width = window.innerWidth;
  H = canvas.height = window.innerHeight;
  particles = Array.from({ length: Math.floor(Math.min(120, W * H / 16000)) }, () => ({
    x: Math.random() * W,
    y: Math.random() * H,
    r: Math.random() * 2 + 0.6,
    vx: (Math.random() - 0.5) * 0.6,
    vy: (Math.random() - 0.5) * 0.6,
    hue: 200 + Math.random() * 120
  }));
}
resize();
window.addEventListener('resize', resize);

function draw() {
  ctx.clearRect(0, 0, W, H);
  for (const p of particles) {
    p.x += p.vx; p.y += p.vy;
    if (p.x < 0 || p.x > W) p.vx *= -1;
    if (p.y < 0 || p.y > H) p.vy *= -1;
    ctx.beginPath();
    const grd = ctx.createRadialGradient(p.x, p.y, 0, p.x, p.y, p.r * 3);
    grd.addColorStop(0, `hsla(${p.hue}, 70%, 60%, .6)`);
    grd.addColorStop(1, 'rgba(11,12,20,0)');
    ctx.fillStyle = grd;
    ctx.arc(p.x, p.y, p.r * 3, 0, Math.PI * 2);
    ctx.fill();
  }
  requestAnimationFrame(draw);
}
draw();

// 3D tilt
const bound = { max: 10 };
card.addEventListener('mousemove', (e) => {
  const rect = card.getBoundingClientRect();
  const x = e.clientX - rect.left, y = e.clientY - rect.top;
  const rx = ((rect.height / 2 - y) / rect.height) * bound.max;
  const ry = ((x - rect.width / 2) / rect.width) * bound.max;
  card.style.transform = `perspective(900px) rotateX(${rx}deg) rotateY(${ry}deg) translateZ(0)`;
});
card.addEventListener('mouseleave', () => { card.style.transform = 'perspective(900px) rotateX(0) rotateY(0)'; });

// Utility: show toast
function showToast(msg, ms = 1800) {
  toast.textContent = msg;
  toast.classList.add('show');
  setTimeout(() => toast.classList.remove('show'), ms);
}

// Ensure there is a hidden role input (keeps server happy)
let hiddenRole = document.getElementById('role');
if (!hiddenRole) {
  hiddenRole = document.createElement('input');
  hiddenRole.type = 'hidden';
  hiddenRole.name = 'role';
  hiddenRole.id = 'role';
  form.appendChild(hiddenRole);
}
// Initialize hiddenRole from active tab
function setRole(role) { hiddenRole.value = role; }
setRole(document.querySelector('.tab.active').dataset.role);

// Role tab click — update UI + hidden role
tabs.addEventListener('click', (e) => {
  const t = e.target.closest('.tab'); if (!t) return;
  tabs.querySelectorAll('.tab').forEach(x => x.classList.remove('active'));
  t.classList.add('active');

  const role = t.dataset.role;
  setRole(role);

  if (role === 'student') {
    title.textContent = 'Student login';
    note.textContent = 'Use your Roll Number and password to continue.';
    user.placeholder = 'Roll Number';
    user.type = 'text';
  } else if (role === 'hod') {
    title.textContent = 'HOD login';
    note.textContent = 'Use your official email and password.';
    user.placeholder = 'Official Email';
    user.type = 'email';
  } else if (role === 'teacher') {
    title.textContent = 'Teacher login';
    note.textContent = 'Use your official email and password.';
    user.placeholder = 'Official Email';
    user.type = 'email';
  } else {
    title.textContent = 'Admin login';
    note.textContent = 'Use your admin username and password.';
    user.placeholder = 'Username';
    user.type = 'text';
  }

  // small visual pulse
  card.style.boxShadow = '0 50px 100px rgba(123,63,228,0.45)';
  setTimeout(() => card.style.boxShadow = '0 40px 80px rgba(0,0,0,0.45)', 220);
});

// Password toggle
togglePwd.addEventListener('click', () => {
  const t = pwd.type === 'password' ? 'text' : 'password';
  pwd.type = t; togglePwd.textContent = t === 'text' ? 'Hide' : 'Show';
});

// Magnetic button + ripple
btn.addEventListener('mousemove', (e) => {
  const r = btn.getBoundingClientRect();
  const x = e.clientX - r.left - r.width / 2;
  const y = e.clientY - r.top - r.height / 2;
  btn.style.transform = `translate(${x * 0.08}px, ${y * 0.12}px)`;
});
btn.addEventListener('mouseleave', () => btn.style.transform = 'translate(0,0)');
btn.addEventListener('click', (e) => {
  const ripple = btn.querySelector('.ripple');
  const rect = btn.getBoundingClientRect();
  ripple.style.setProperty('--x', `${e.clientX - rect.left}px`);
  ripple.style.setProperty('--y', `${e.clientY - rect.top}px`);
  ripple.innerHTML = '';
  const span = document.createElement('span');
  span.style.left = ripple.style.getPropertyValue('--x');
  span.style.top = ripple.style.getPropertyValue('--y');
  ripple.appendChild(span);
});

// SINGLE submit handler — validates, sets role, and POSTS to servlet
form.addEventListener('submit', (e) => {
  e.preventDefault();

  const u = user.value.trim();
  const p = pwd.value.trim();
  const activeRole = document.querySelector('.tab.active').dataset.role || hiddenRole.value || 'student';

  // Validate inputs
  if (!u || !p) {
    showToast('Please fill all fields');
    return;
  }

  // Make sure hidden role is set (redundant safe-set)
  setRole(activeRole);

  // Prepare form for real submit
  form.method = 'POST';            // use POST for credentials
  form.action = 'LoginServlet';    // server-side servlet path

  // disable button to prevent double submit
  btn.disabled = true;
  btn.style.opacity = '0.85';

  // submit
  form.submit();
});

// Forgot password flow
document.getElementById('forgot').addEventListener('click', () => {
  showToast('Contact department to reset password', 2000);
});
  </script>
</body>
</html>
