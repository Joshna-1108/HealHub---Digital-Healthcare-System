<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>Patient View - Heal Hub Admin Portal</title>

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
        radial-gradient(circle at 15% 35%, rgba(53,188,216,0.09), transparent 30%),
        radial-gradient(circle at 85% 65%, rgba(199,210,223,0.08), transparent 32%),
        #080f1c;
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

/* LOGOUT */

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
    width: 96%;
    max-width: 1600px;
    margin: 25px auto;
    padding: 0 10px;
    flex: 1;
}

/* PATIENT CARD */

.patient-card {
    width: 100%;
    margin: 15px auto;
    padding: 30px 25px;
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

.patient-card::before {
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

.patient-card:hover::before {
    width: 100%;
}

.patient-card:hover {
    border-color: rgba(199,210,223,0.7);
    box-shadow:
        0 0 18px rgba(199,210,223,0.13),
        0 12px 35px rgba(0,0,0,0.4);
}

/* HEADING */

.patient-card h2 {
    color: #ffffff;
    text-align: center;
    margin-bottom: 28px;
    font-size: 26px;
    font-weight: 700;
}

.patient-card h2 span {
    color: var(--sky-light);
}

/* TABLE WRAPPER */

.table-wrapper {
    width: 100%;
    overflow-x: auto;
    border-radius: 9px;
    border: 1px solid var(--silver-border);
}

/* TABLE */

.patient-table {
    width: 100%;
    min-width: 1050px;
    border-collapse: collapse;
    background: #132238;
    table-layout: auto;
}

/* TABLE HEADINGS */

.patient-table th {
    background: #101d30;
    color: #72d9ee;
    padding: 15px 12px;
    text-align: center;
    font-size: 14px;
    font-weight: 700;
    border: 1px solid rgba(199,210,223,0.2);
    white-space: nowrap;
}

/* TABLE DATA */

.patient-table td {
    padding: 14px 12px;
    text-align: center;
    font-size: 13px;
    color: #e4edf7;
    border: 1px solid rgba(199,210,223,0.15);
    line-height: 1.5;
    overflow-wrap: anywhere;
}

.patient-table tbody tr {
    transition: 0.3s ease;
}

.patient-table tbody tr:nth-child(even) {
    background: rgba(255,255,255,0.035);
}

.patient-table tbody tr:hover {
    background: rgba(53,188,216,0.12);
    box-shadow: inset 0 0 12px rgba(53,188,216,0.08);
}

/* TABLE SCROLLBAR */

.table-wrapper::-webkit-scrollbar {
    height: 9px;
}

.table-wrapper::-webkit-scrollbar-track {
    background: #101d30;
    border-radius: 10px;
}

.table-wrapper::-webkit-scrollbar-thumb {
    background: #53748f;
    border-radius: 10px;
}

.table-wrapper::-webkit-scrollbar-thumb:hover {
    background: var(--sky);
}

/* CARD ANIMATION */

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

/* FOOTER */

footer {
    width: 100%;
    background: #101d30;
    color: #dce6f2;
    text-align: center;
    padding: 23px 15px;
    font-size: 14px;
    border-top: 1px solid rgba(255,255,255,0.12);
    margin-top: auto;
}

/* TABLET */

@media(max-width: 1024px) {

    .container {
        width: 98%;
    }

    .patient-card {
        padding: 25px 18px;
    }

    .patient-card h2 {
        font-size: 23px;
    }
}

/* MOBILE */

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
        width: 98%;
        margin: 15px auto;
        padding: 0 5px;
    }

    .patient-card {
        padding: 22px 12px;
    }

    .patient-card h2 {
        font-size: 21px;
        margin-bottom: 20px;
    }

    .patient-table {
        min-width: 1050px;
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

<!-- HEADER -->

<header class="header-nav">

    <a href="admin.jsp" class="logo">
        ✚ <span>Heal</span> Hub
    </a>

    <nav class="nav-links">

        <a href="admin.jsp">Admin Home</a>

        <a href="viewpatients.jsp">Patients List</a>

        <a href="search.jsp">Search Patient</a>

        <a href="logout" class="btn-danger">Logout</a>

    </nav>

</header>

<!-- PATIENT DETAILS -->

<div class="container">

    <div class="patient-card">

        <h2>Patient <span>Detailed View</span></h2>

        <div class="table-wrapper">

            <table class="patient-table">

                <thead>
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
                </thead>

                <tbody>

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

                </tbody>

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