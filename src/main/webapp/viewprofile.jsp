<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>User Info | Heal Hub</title>

<style>
:root {
    --navy: #101d30;
    --navy-light: #1b3048;
    --sky-bg: #dff3fc;
    --sky-card: #cceafa;
    --sky-hover: #b9e3f7;
    --blue: #2588c7;
    --blue-dark: #17669e;
    --cyan: #35bcd8;
    --text-dark: #102d46;
    --silver: #e8f0f6;
    --silver-border: #a9c6d9;
}

* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
}

body {
    min-height: 100vh;
    font-family: Arial, sans-serif;
    background: radial-gradient(circle at center, #1b3048, #080f1c);
    color: white;
    display: flex;
    flex-direction: column;
    overflow-x: hidden;
}

/* HEADER */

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
    box-shadow: 0 4px 15px rgba(0,0,0,0.15);
}

.logo {
    color: #72d9ee;
    font-size: 26px;
    font-weight: 700;
    letter-spacing: 1px;
    text-decoration: none;
    transition: 0.35s ease;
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

.nav-links a::after {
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
    text-shadow: 0 0 5px rgba(255,255,255,0.8),
                 0 0 12px rgba(190,215,235,0.7);
}

.nav-links a:hover::after {
    width: 100%;
}

/* LOGOUT BUTTON */

.btn-danger {
    background: #dc3545;
    color: white !important;
    padding: 9px 17px;
    border-radius: 6px;
    transition: 0.3s ease;
}

.btn-danger::after {
    display: none;
}

.btn-danger:hover {
    background: #b02a37;
    box-shadow: 0 0 13px rgba(220,53,69,0.5);
}

/* MAIN CONTAINER */

.container {
    width: 92%;
    max-width: 1500px;
    margin: 35px auto;
    flex: 1;
}

/* PROFILE CARD */

.card {
    width: 100%;
    padding: 30px;
    background: rgba(16,29,48,0.95);
    border: 1px solid var(--silver-border);
    border-radius: 15px;
    position: relative;
    overflow: hidden;
    box-shadow: 0 12px 30px rgba(0,0,0,0.35),
                0 0 15px rgba(199,210,223,0.08);
    animation: cardReveal 0.8s ease both;
    transition: 0.35s ease;
}

.card::before {
    content: "";
    position: absolute;
    top: 0;
    left: 0;
    width: 100%;
    height: 3px;
    background: linear-gradient(
        90deg,
        transparent,
        #e8f0f6,
        #72d9ee,
        #e8f0f6,
        transparent
    );
}

.card:hover {
    box-shadow: 0 15px 35px rgba(0,0,0,0.4),
                0 0 22px rgba(199,210,223,0.16);
}

/* HEADING */

.card h2 {
    text-align: center;
    color: #ffffff;
    font-size: 28px;
    margin-bottom: 30px;
    padding-bottom: 15px;
    position: relative;
}

.card h2::after {
    content: "";
    position: absolute;
    width: 90px;
    height: 3px;
    background: var(--cyan);
    bottom: 0;
    left: 50%;
    transform: translateX(-50%);
    border-radius: 5px;
    box-shadow: 0 0 10px rgba(53,188,216,0.5);
}

/* TABLE WRAPPER */

.table-wrapper {
    width: 100%;
    overflow-x: auto;
    border-radius: 9px;
    border: 1px solid var(--silver-border);
}

/* TABLE */

table {
    width: 100%;
    min-width: 1100px;
    border-collapse: collapse;
    background: var(--navy-light);
}

th, td {
    padding: 17px 13px;
    text-align: center;
    border: 1px solid rgba(169,198,217,0.25);
    font-size: 14px;
    overflow-wrap: anywhere;
}

/* TABLE HEADER */

th {
    background: #243d58;
    color: #72d9ee;
    font-size: 14px;
    font-weight: 700;
    white-space: nowrap;
}

/* TABLE DATA */

td {
    color: #e4eaf2;
    background: #15283e;
}

tr:nth-child(even) td {
    background: #1b3048;
}

tr:hover td {
    background: #29445f;
    color: #ffffff;
    transition: 0.3s ease;
}

/* FOOTER */

footer {
    width: 100%;
    padding: 20px;
    text-align: center;
    background: #101d30;
    color: #e4eaf2;
    font-size: 14px;
    border-top: 1px solid rgba(255,255,255,0.15);
    margin-top: auto;
}

/* FLOATING DECORATIONS */

.floating-icon {
    position: fixed;
    color: rgba(114,217,238,0.12);
    font-size: 30px;
    pointer-events: none;
    animation: float 7s ease-in-out infinite;
    z-index: 0;
}

.icon-one {
    top: 25%;
    left: 3%;
}

.icon-two {
    top: 65%;
    right: 4%;
    animation-delay: 1s;
}

.icon-three {
    bottom: 15%;
    left: 12%;
    animation-delay: 2s;
}

/* ANIMATIONS */

@keyframes cardReveal {
    from {
        opacity: 0;
        transform: translateY(25px);
    }
    to {
        opacity: 1;
        transform: translateY(0);
    }
}

@keyframes float {
    0%, 100% {
        transform: translateY(0) rotate(0deg);
    }
    50% {
        transform: translateY(-22px) rotate(12deg);
    }
}

/* RESPONSIVE */

@media (max-width: 768px) {

    .header-nav {
        flex-direction: column;
        gap: 18px;
        padding: 18px 5%;
    }

    .nav-links {
        gap: 20px;
        flex-wrap: wrap;
        justify-content: center;
    }

    .container {
        width: 95%;
        margin: 25px auto;
    }

    .card {
        padding: 22px 15px;
    }

    .card h2 {
        font-size: 23px;
    }

    th, td {
        padding: 13px 10px;
        font-size: 13px;
    }
}

@media (prefers-reduced-motion: reduce) {
    *,
    *::before,
    *::after {
        animation: none !important;
        transition: none !important;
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

    <a href="patient.jsp" class="logo">✚ <span>Heal</span> Hub</a>

    <nav class="nav-links">
        <a href="patient.jsp">User Home</a>
        <a href="viewprofile">User Info</a>
        <a href="logout" class="btn-danger">Logout</a>
    </nav>

</header>

<!-- FLOATING ICONS -->

<div class="floating-icon icon-one">✧</div>
<div class="floating-icon icon-two">♡</div>
<div class="floating-icon icon-three">✦</div>

<!-- PROFILE DETAILS -->

<div class="container">

    <div class="card">

        <h2>User Profile Details</h2>

        <div class="table-wrapper">

            <table>

                <tr>
                    <th>Id</th>
                    <th>Name</th>
                    <th>Email</th>
                    <th>Age</th>
                    <th>Disease</th>
                    <th>Mobile</th>
                    <th>Address</th>
                    <th>Appointment Date</th>
                    <th>Fee</th>
                    <th>Password</th>
                </tr>

                <tr>
                    <td>${patient.id}</td>
                    <td>${patient.name}</td>
                    <td>${patient.email}</td>
                    <td>${patient.age}</td>
                    <td>${patient.disease}</td>
                    <td>${patient.mobile}</td>
                    <td>${patient.address}</td>
                    <td>${patient.appointmentDate}</td>
                    <td>${patient.fee}</td>
                    <td>${patient.password}</td>
                </tr>

            </table>

        </div>

    </div>

</div>

<!-- FOOTER -->

<footer>
    © 2026 Heal Hub. All Rights Reserved.
</footer>

</body>
</html>