<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">
<title>Search Patient - Heal Hub Admin Portal</title>

<style>
:root {
    --navy: #080f1c;
    --navy-light: #111c2d;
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
    background: var(--navy);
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

/* MAIN CONTAINER */

.container {
    width: 95%;
    max-width: 1100px;
    margin: auto;
    padding: 25px 20px;
    flex: 1;
    display: flex;
    align-items: center;
    justify-content: center;
}

/* SMALLER SEARCH CARD */

.card {
    width: 100%;
    max-width: 440px;
    margin: 15px auto;
    padding: 25px 28px;
    background: #17263a;
    border: 1px solid var(--silver-border);
    border-radius: 14px;
    position: relative;
    overflow: hidden;
    box-shadow: 0 10px 28px rgba(0,0,0,0.3),
                0 0 12px rgba(199,210,223,0.05);
    animation: cardReveal 0.8s ease both;
    transition: 0.35s ease;
}

/* SILVER TOP BORDER */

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
    border-color: rgba(199,210,223,0.7);
    box-shadow: 0 0 15px rgba(199,210,223,0.15),
                0 12px 30px rgba(0,0,0,0.35);
}

/* SEARCH ICON */

.search-icon {
    width: 55px;
    height: 55px;
    margin: 0 auto 14px;
    display: flex;
    align-items: center;
    justify-content: center;
    background: rgba(53,188,216,0.12);
    border: 1px solid rgba(255,255,255,0.3);
    border-radius: 50%;
    color: var(--sky-light);
    font-size: 25px;
}

/* HEADING */

.card h2 {
    color: #ffffff;
    text-align: center;
    font-size: 23px;
    font-weight: 800;
    margin-bottom: 9px;
}

.card h2 span {
    color: var(--sky-light);
}

.card-description {
    color: var(--muted);
    text-align: center;
    font-size: 13px;
    line-height: 1.6;
    margin-bottom: 20px;
}

/* SEARCH FORM */

.search-form {
    display: flex;
    align-items: stretch;
    gap: 9px;
}

.search-input {
    flex: 1;
    min-width: 0;
    padding: 11px 13px;
    background: #f4faff;
    border: 1px solid #9ebbd0;
    border-radius: 7px;
    color: #102d46;
    font-size: 13px;
    outline: none;
    transition: 0.3s ease;
}

.search-input::placeholder {
    color: #718ba0;
}

.search-input:focus {
    background: #ffffff;
    border-color: var(--sky-light);
    box-shadow: 0 0 0 3px rgba(53,188,216,0.2),
                0 0 12px rgba(255,255,255,0.2);
}

/* SEARCH BUTTON */

.btn {
    display: inline-block;
    padding: 10px 19px;
    background: var(--sky);
    color: #071a2b;
    border: 1px solid var(--sky);
    border-radius: 7px;
    font-size: 13px;
    font-weight: 750;
    cursor: pointer;
    position: relative;
    overflow: hidden;
    transition: 0.35s ease;
}

/* SILVER SHINE */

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
    box-shadow: 0 0 12px rgba(53,188,216,0.5),
                0 0 18px rgba(255,255,255,0.2);
}

.btn:active {
    transform: scale(0.97);
}

/* STATUS MESSAGE */

.status-message {
    margin-bottom: 15px;
    padding: 10px;
    background: rgba(53,188,216,0.12);
    border: 1px solid rgba(53,188,216,0.4);
    border-radius: 7px;
    color: #eafaff;
    text-align: center;
    font-size: 13px;
    line-height: 1.5;
}

/* ANIMATION */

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

/* RESPONSIVE */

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
        padding: 25px 15px;
    }
}

@media (max-width: 480px) {
    .card {
        padding: 23px 18px;
    }

    .search-form {
        flex-direction: column;
    }

    .search-input,
    .btn {
        width: 100%;
    }

    .card h2 {
        font-size: 21px;
    }
}

/* REDUCED MOTION */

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

            <div class="search-icon">
                ⌕
            </div>

            <h2>Search Patient <span>Records</span></h2>

            <p class="card-description">
                Find registered patient information using their email address.
            </p>

            <%
                if(request.getAttribute("status") != null)
                {
            %>

                <div class="status-message">
                    <%=request.getAttribute("status")%>
                </div>

            <%
                }
            %>

            <form action="findByEmail" class="search-form">

                <input
                    type="text"
                    name="email"
                    placeholder="Enter mail id.."
                    class="search-input"
                    required
                />

                <button type="submit" class="btn">
                    Search →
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