<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Edit Patient - Heal Hub Admin Portal</title>

<style>

:root {
    --navy: #080f1c;
    --navy-light: #101d30;
    --navy-card: #17263a;
    --sky: #35bcd8;
    --sky-light: #72d9ee;
    --silver: #c7d2df;
    --silver-border: rgba(199,210,223,0.3);
    --text: #edf5ff;
    --muted: #a9bbcf;
}

* {
    box-sizing: border-box;
    margin: 0;
    padding: 0;
    font-family: 'Segoe UI', Arial, sans-serif;
}

body {
    min-height: 100vh;
    display: flex;
    flex-direction: column;
    color: var(--text);
    background:
        radial-gradient(circle at 15% 35%,
            rgba(53,188,216,0.09), transparent 30%),
        radial-gradient(circle at 85% 65%,
            rgba(199,210,223,0.08), transparent 32%),
        #080f1c;
    overflow-x: hidden;
}

/* HEADER - SAME AS HOMEPAGE */

.header-nav {
    width: 100%;
    min-height: 75px;
    padding: 15px 7%;
    display: flex;
    align-items: center;
    justify-content: space-between;
    background: #101d30;
    border-bottom: 1px solid rgba(255,255,255,0.15);
    position: sticky;
    top: 0;
    z-index: 1000;
    box-shadow: 0 4px 15px rgba(0,0,0,0.25);
}

.logo {
    color: #72d9ee;
    font-size: 26px;
    font-weight: 700;
    letter-spacing: 1px;
    text-decoration: none;
    transition: 0.35s ease;
    white-space: nowrap;
}

.logo span {
    color: #ffffff;
}

.logo:hover {
    transform: scale(1.04);
    text-shadow: 0 0 14px rgba(255,255,255,0.6);
}

.nav-links {
    display: flex;
    align-items: center;
    gap: 32px;
}

.nav-links a {
    color: #e4eaf2;
    text-decoration: none;
    font-size: 15px;
    font-weight: 600;
    position: relative;
    transition: 0.3s ease;
}

.nav-links a:not(.btn-danger)::after {
    content: "";
    position: absolute;
    width: 0;
    height: 2px;
    left: 0;
    bottom: -7px;
    background: #e5edf5;
    transition: 0.3s ease;
}

.nav-links a:hover {
    color: #ffffff;
    text-shadow:
        0 0 5px rgba(255,255,255,0.8),
        0 0 12px rgba(190,215,235,0.7);
}

.nav-links a:hover::after {
    width: 100%;
}

/* LOGOUT BUTTON */

.btn-danger {
    background: rgba(255,75,75,0.12);
    color: #ff8585 !important;
    padding: 9px 17px;
    border: 1px solid rgba(255,75,75,0.25);
    border-radius: 7px;
    transition: 0.3s ease;
}

.btn-danger:hover {
    background: #e74c4c;
    color: white !important;
    border-color: #ff8585;
    box-shadow: 0 0 18px rgba(231,76,76,0.4);
    transform: translateY(-2px);
}

/* MAIN CONTAINER */

.container {
    width: 100%;
    max-width: 1100px;
    margin: auto;
    padding: 25px 20px;
    flex: 1;
    display: flex;
    align-items: center;
    justify-content: center;
}

/* EDIT FORM CARD */

.form-card {
    width: 100%;
    max-width: 600px;
    margin: 15px auto;
    padding: 30px 35px;
    background: var(--navy-card);
    border: 1px solid var(--silver-border);
    border-radius: 15px;
    position: relative;
    overflow: hidden;
    box-shadow:
        0 12px 30px rgba(0,0,0,0.35),
        0 0 15px rgba(199,210,223,0.05);
    animation: cardReveal 0.8s ease both;
    transition: 0.35s ease;
}

/* SILVER TOP BORDER */

.form-card::before {
    content: "";
    position: absolute;
    top: 0;
    left: 50%;
    width: 0;
    height: 3px;
    transform: translateX(-50%);
    background: linear-gradient(
        90deg,
        transparent,
        #ffffff,
        var(--silver),
        transparent
    );
    transition: width 0.5s ease;
}

.form-card:hover::before {
    width: 100%;
}

.form-card:hover {
    border-color: rgba(199,210,223,0.7);
    box-shadow:
        0 0 18px rgba(199,210,223,0.13),
        0 12px 35px rgba(0,0,0,0.4);
}

/* FORM HEADING */

.form-card h2 {
    color: #ffffff;
    text-align: center;
    font-size: 24px;
    margin-bottom: 8px;
}

.form-card h2 span {
    color: var(--sky-light);
}

.form-card h1 {
    text-align: center;
    font-size: 14px;
    font-weight: 500;
    color: var(--muted);
    margin-bottom: 17px;
}

/* STATUS MESSAGE */

.status-message {
    text-align: center;
    padding: 9px;
    margin-bottom: 14px;
    color: #eafaff;
    background: rgba(53,188,216,0.12);
    border: 1px solid rgba(53,188,216,0.4);
    border-radius: 7px;
    font-size: 13px;
}

/* FORM GROUPS */

.form-group {
    margin-bottom: 12px;
}

.form-group label {
    display: block;
    font-size: 13px;
    font-weight: 600;
    color: #eaf5fc;
    margin-bottom: 5px;
}

.form-group input,
.form-group select,
.form-group textarea {
    display: block;
    width: 100%;
    padding: 10px 12px;
    border: 1px solid #7895ad;
    border-radius: 7px;
    font-size: 13px;
    background: #f4faff;
    color: #102d46;
    outline: none;
    transition: 0.3s ease;
}

.form-group input:focus,
.form-group select:focus,
.form-group textarea:focus {
    background: #ffffff;
    border-color: var(--sky-light);
    box-shadow:
        0 0 0 3px rgba(53,188,216,0.2),
        0 0 12px rgba(255,255,255,0.15);
}

/* READONLY INPUT */

.form-group input[readonly] {
    background: #dce6ee;
    color: #52677a;
    cursor: not-allowed;
}

/* UPDATE BUTTON */

.btn {
    width: 100%;
    padding: 11px;
    margin-top: 7px;
    background: var(--sky);
    color: #071a2b;
    border: 1px solid var(--sky);
    border-radius: 7px;
    font-size: 14px;
    font-weight: 750;
    cursor: pointer;
    position: relative;
    overflow: hidden;
    transition: 0.35s ease;
}

/* SILVER BUTTON SHINE */

.btn::before {
    content: "";
    position: absolute;
    top: 0;
    left: -120%;
    width: 65%;
    height: 100%;
    background: linear-gradient(
        110deg,
        transparent,
        rgba(255,255,255,0.65),
        transparent
    );
    transform: skewX(-25deg);
    transition: 0.7s ease;
}

.btn:hover::before {
    left: 150%;
}

.btn:hover {
    background: var(--sky-light);
    border-color: #ffffff;
    transform: translateY(-2px);
    box-shadow:
        0 0 12px rgba(53,188,216,0.5),
        0 0 18px rgba(255,255,255,0.2);
}

.btn:active {
    transform: scale(0.98);
}

/* CARD ANIMATION */

@keyframes cardReveal {
    from {
        opacity: 0;
        transform: translateY(30px) scale(0.97);
    }

    to {
        opacity: 1;
        transform: translateY(0) scale(1);
    }
}

/* FOOTER */

footer {
    background: #101d30;
    color: #dce6f2;
    text-align: center;
    padding: 23px 15px;
    font-size: 14px;
    border-top: 1px solid rgba(255,255,255,0.12);
    margin-top: auto;
}

/* RESPONSIVE DESIGN */

@media(max-width: 768px) {

    .header-nav {
        flex-direction: column;
        gap: 18px;
        padding: 15px;
    }

    .nav-links {
        flex-wrap: wrap;
        justify-content: center;
        gap: 15px 20px;
    }

    .nav-links a {
        font-size: 13px;
    }

    .container {
        padding: 20px 15px;
    }

    .form-card {
        max-width: 600px;
        padding: 25px 22px;
    }
}

@media(max-width: 480px) {

    .logo {
        font-size: 23px;
    }

    .form-card {
        padding: 22px 17px;
    }

    .form-card h2 {
        font-size: 21px;
    }
}

/* REDUCED MOTION */

@media(prefers-reduced-motion: reduce) {

    *,
    *::before,
    *::after {
        animation-duration: 0.01ms !important;
        animation-iteration-count: 1 !important;
        transition-duration: 0.01ms !important;
    }
}

</style>
</head>

<body>

    <%
        String email = (String)session.getAttribute("email");

        if(email == null){
            response.sendRedirect("login.jsp");
        }
    %>

    <!-- HEADER -->

    <header class="header-nav">

        <a href="admin.jsp" class="logo">
            ✚ <span>Heal</span> Hub
        </a>

        <nav class="nav-links">

            <a href="admin.jsp">Admin Home</a>

            <a href="viewemps.jsp">Patients List</a>

            <a href="search.jsp">Search Patient</a>

            <a href="logout" class="btn-danger">Logout</a>

        </nav>

    </header>

    <!-- EDIT PATIENT FORM -->

    <div class="container">

        <div class="form-card">

            <h2>Edit Patient <span>Info</span></h2>

            <form action='edituser'>

                <h1>Edit Patient Details Here</h1>

                <% if(request.getAttribute("status") != null){ %>

                    <div class="status-message">
                        <%=request.getAttribute("status")%>
                    </div>

                <% } %>

                <div class="form-group">

                    <label for="id">Id</label>

                    <input
                        type="text"
                        name="id"
                        value='<%=request.getParameter("id") %>'
                        required
                        readonly
                    />

                </div>

                <div class="form-group">

                    <label for="name">Name</label>

                    <input
                        type="text"
                        name="name"
                        value='<%=request.getParameter("name") %>'
                        required
                    />

                </div>

                <div class="form-group">

                    <label for="email">Email</label>

                    <input
                        type="text"
                        name="email"
                        value='<%=request.getParameter("email") %>'
                        required
                    />

                </div>

                <div class="form-group">

                    <label for="age">Enter Age</label>

                    <input
                        type="text"
                        name="age"
                        value='<%=request.getParameter("age") %>'
                        required
                    />

                </div>

                <div class="form-group">

                    <label for="disease">Disease</label>

                    <input
                        type="text"
                        name="disease"
                        value='<%=request.getParameter("disease") %>'
                        required
                    />

                </div>

                <div class="form-group">

                    <label for="mobile">Mobile Number</label>

                    <input
                        type="text"
                        name="mobile"
                        value='<%=request.getParameter("mobile") %>'
                        pattern="[0-9]{10}"
                        required
                    />

                </div>

                <div class="form-group">

                    <label for="address">Address</label>

                    <input
                        type="text"
                        name="address"
                        value='<%=request.getParameter("address") %>'
                        required
                    />

                </div>

                <div class="form-group">

                    <label for="appointmentDate">Appointment Date</label>

                    <input
                        type="text"
                        name="appointmentDate"
                        value='<%=request.getParameter("appointmentDate") %>'
                        required
                    />

                </div>

                <div class="form-group">

                    <label for="fee">Consultation Fee (₹)</label>

                    <input
                        type="number"
                        name="fee"
                        value='<%=request.getParameter("fee") %>'
                        placeholder="500"
                        min="0"
                        required
                    />

                </div>

                <button type="submit" class="btn">
                    Update Patient →
                </button>

            </form>

        </div>

    </div>

    <!-- FOOTER -->

    <footer>
        © 2026 Heal Hub. All Rights Reserved.
    </footer>

</body>
</html>