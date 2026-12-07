<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>

<!DOCTYPE html>
<html>

<head>

<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>Patients List - Heal Hub Admin Portal</title>

<style>

:root {
    --navy: #080f1c;
    --navy-light: #111c2d;
    --navy-card: #17263a;
    --navy-hover: #20344d;

    --sky: #35bcd8;
    --sky-light: #72d9ee;
    --sky-dark: #17669e;

    --silver: #c7d2df;
    --silver-border: rgba(199,210,223,0.3);

    --text: #edf5ff;
    --muted: #a9bbcf;

    --red: #dc4c55;
    --red-dark: #b92e3b;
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
    background: var(--navy);

    overflow-x: hidden;
}

/* =================================
   HEADER - SAME AS HOMEPAGE
================================= */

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

    text-shadow:
        0 0 5px rgba(255,255,255,0.8),
        0 0 12px rgba(190,215,235,0.7);
}

.nav-links a:hover::after {
    width: 100%;
}

/* =================================
   MAIN CONTAINER
================================= */

.container {
    width: 96%;
    max-width: 1700px;

    margin: 35px auto;
    padding: 0 10px;

    flex: 1;
}

/* =================================
   PATIENT DIRECTORY CARD
================================= */

.card {
    width: 100%;

    margin: 10px auto;
    padding: 30px;

    background: var(--navy-light);

    border: 1px solid var(--silver-border);
    border-radius: 16px;

    position: relative;
    overflow: hidden;

    box-shadow:
        0 10px 35px rgba(0,0,0,0.3),
        0 0 15px rgba(199,210,223,0.05);

    animation: cardReveal 0.8s ease both;

    transition: 0.35s ease;
}

/* Silver top line */

.card::before {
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

.card:hover::before {
    width: 100%;
}

.card:hover {
    border-color: rgba(199,210,223,0.65);

    box-shadow:
        0 0 15px rgba(199,210,223,0.13),
        0 12px 35px rgba(0,0,0,0.3);
}

/* =================================
   CARD HEADING
================================= */

.card h2 {
    color: #ffffff;

    font-size: 27px;
    font-weight: 800;

    text-align: center;

    margin-bottom: 28px;
    letter-spacing: 0.5px;
}

.card h2 span {
    color: var(--sky-light);
}

/* =================================
   TABLE CONTAINER
================================= */

.table-wrapper {
    width: 100%;
    overflow-x: auto;

    border: 1px solid var(--silver-border);
    border-radius: 10px;

    background: var(--navy-card);
}

/* =================================
   PATIENT TABLE
================================= */

table {
    width: 100%;

    border-collapse: collapse;
    margin: 0;

    background: var(--navy-card);

    table-layout: auto;
}

th,
td {
    padding: 14px 15px;

    text-align: center;

    border: 1px solid rgba(199,210,223,0.13);

    font-size: 13px;
    white-space: nowrap;
}

/* Table headings */

th {
    background: #20344d;

    color: #ffffff;

    font-weight: 700;
    font-size: 13px;

    letter-spacing: 0.3px;
}

/* Table data */

td {
    color: #dce8f5;
}

/* Alternate rows */

tr:nth-child(even) {
    background: #1b2b40;
}

tr:nth-child(odd) {
    background: #142338;
}

/* Row hover */

tbody tr {
    transition: 0.3s ease;
}

tr:hover {
    background: #263c55;
    box-shadow: inset 0 0 12px rgba(199,210,223,0.08);
}

tr:hover td {
    color: #ffffff;
}

/* =================================
   EDIT BUTTON
================================= */

td a {
    display: inline-block;

    padding: 8px 17px;

    text-decoration: none;

    border-radius: 6px;

    font-size: 13px;
    font-weight: 700;

    transition: 0.3s ease;
}

/* Sky blue Edit */

td a[href*="edit"] {
    background: var(--sky);
    color: #071a2b;

    border: 1px solid var(--sky);
}

td a[href*="edit"]:hover {
    background: var(--sky-light);

    color: #071a2b;

    border-color: #ffffff;

    transform: translateY(-3px);

    box-shadow:
        0 0 10px rgba(53,188,216,0.5),
        0 0 15px rgba(255,255,255,0.2);
}

/* =================================
   DELETE BUTTON
================================= */

td a[href*="delete"] {
    background: var(--red);
    color: #ffffff;

    border: 1px solid var(--red);
}

td a[href*="delete"]:hover {
    background: var(--red-dark);

    border-color: #ffffff;

    transform: translateY(-3px);

    box-shadow:
        0 0 10px rgba(220,76,85,0.5),
        0 0 15px rgba(255,255,255,0.15);
}

/* =================================
   ANIMATION
================================= */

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

/* =================================
   CUSTOM SCROLLBAR
================================= */

.table-wrapper::-webkit-scrollbar {
    height: 9px;
}

.table-wrapper::-webkit-scrollbar-track {
    background: var(--navy);
    border-radius: 10px;
}

.table-wrapper::-webkit-scrollbar-thumb {
    background: #42617d;
    border-radius: 10px;
}

.table-wrapper::-webkit-scrollbar-thumb:hover {
    background: var(--sky);
}

/* =================================
   FOOTER - SAME AS HOMEPAGE
================================= */

footer {
    background: #101d30;

    color: #dce6f2;

    text-align: center;

    padding: 23px 15px;

    font-size: 14px;

    border-top: 1px solid rgba(255,255,255,0.12);

    margin-top: auto;
}

/* =================================
   RESPONSIVE DESIGN
================================= */

@media (max-width: 768px) {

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
        margin: 20px auto;
        padding: 0 5px;
    }

    .card {
        padding: 20px 12px;
    }

    .card h2 {
        font-size: 23px;
    }

    table {
        min-width: 1200px;
    }

}

@media (prefers-reduced-motion: reduce) {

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

            <a href="viewpatients">Patients List</a>

            <a href="search.jsp">Search Patient</a>

            <a href="logout">Logout</a>

        </nav>

    </header>


    <!-- MAIN CONTENT -->

    <div class="container">

        <div class="card">

            <h2>Patients <span>Directory</span></h2>

            <div class="table-wrapper">

                <table>

                    <thead>

                        <tr>

                            <th>Id</th>

                            <th>Name</th>

                            <th>Email</th>

                            <th>Age</th>

                            <th>Disease</th>

                            <th>Mobile</th>

                            <th>Address</th>

                            <th>AppointmentDate</th>

                            <th>Fee</th>

                            <!-- <th>Password</th> -->

                            <th>Edit</th>

                            <th>Delete</th>

                        </tr>

                    </thead>

                    <tbody>

                        <c:forEach items="${patientList}" var="patient">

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

                                <!-- <td>${patient.password}</td> -->

                                <td>

                                    <a href='edit.jsp?id=${patient.id}&name=${patient.name}&email=${patient.email}&age=${patient.age}&disease=${patient.disease}&mobile=${patient.mobile}&address=${patient.address}&appointmentDate=${patient.appointmentDate}&fee=${patient.fee}'>Edit</a>

                                </td>

                                <td>

                                    <a href='delete?id=${patient.id}'>Delete</a>

                                </td>

                            </tr>

                        </c:forEach>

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