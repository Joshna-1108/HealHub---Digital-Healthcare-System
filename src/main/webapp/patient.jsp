<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>Patient Dashboard | Heal Hub</title>

<style>
:root {
    --navy: #101d30;
    --navy-light: #1b3048;
    --sky-bg: #dff3fc;
    --blue: #2588c7;
    --cyan: #35bcd8;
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

/* MAIN WELCOME SECTION */

main {
    flex: 1;
    display: flex;
    align-items: center;
    justify-content: center;
    padding: 40px 20px;
}

.welcome-section {
    width: 100%;
    max-width: 850px;
    text-align: center;
    padding: 55px 35px;
    border: 1px solid rgba(232,240,246,0.35);
    border-radius: 20px;
    background: rgba(27,48,72,0.65);
    box-shadow: 0 15px 40px rgba(0,0,0,0.3),
                0 0 20px rgba(199,210,223,0.08);
    position: relative;
    overflow: hidden;
    animation: welcomeReveal 0.9s ease both;
    transition: 0.4s ease;
}

.welcome-section::before {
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
    animation: borderGlow 3s linear infinite;
}

.welcome-section:hover {
    transform: translateY(-5px);
    box-shadow: 0 18px 45px rgba(0,0,0,0.4),
                0 0 25px rgba(232,240,246,0.16);
}

.welcome-icon {
    width: 75px;
    height: 75px;
    margin: 0 auto 22px;
    display: flex;
    align-items: center;
    justify-content: center;
    border: 1px solid var(--silver-border);
    border-radius: 50%;
    color: #72d9ee;
    font-size: 38px;
    box-shadow: 0 0 18px rgba(232,240,246,0.15);
    animation: iconFloat 3s ease-in-out infinite;
}

.welcome-section h1 {
    color: #ffffff;
    font-size: 38px;
    margin-bottom: 18px;
    letter-spacing: 0.5px;
}

.welcome-section h1 span {
    color: #72d9ee;
}

.welcome-section p {
    max-width: 650px;
    margin: 0 auto;
    color: #d4e2ed;
    font-size: 17px;
    line-height: 1.8;
}

/* FLOATING DECORATIONS */

.floating-icon {
    position: fixed;
    color: rgba(114,217,238,0.15);
    font-size: 30px;
    pointer-events: none;
    animation: float 7s ease-in-out infinite;
}

.icon-one {
    top: 25%;
    left: 8%;
}

.icon-two {
    top: 65%;
    right: 10%;
    animation-delay: 1s;
}

.icon-three {
    bottom: 15%;
    left: 18%;
    animation-delay: 2s;
}

.icon-four {
    top: 18%;
    right: 20%;
    animation-delay: 3s;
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
}

/* ANIMATIONS */

@keyframes welcomeReveal {
    from {
        opacity: 0;
        transform: translateY(25px);
    }
    to {
        opacity: 1;
        transform: translateY(0);
    }
}

@keyframes borderGlow {
    0% {
        background-position: -400px 0;
    }
    100% {
        background-position: 400px 0;
    }
}

@keyframes iconFloat {
    0%, 100% {
        transform: translateY(0);
    }
    50% {
        transform: translateY(-8px);
    }
}

@keyframes float {
    0%, 100% {
        transform: translateY(0) rotate(0deg);
    }
    50% {
        transform: translateY(-25px) rotate(15deg);
    }
}

/* RESPONSIVE */

@media (max-width: 700px) {
    .header-nav {
        flex-direction: column;
        gap: 18px;
        padding: 18px 5%;
    }

    .nav-links {
        gap: 18px;
        flex-wrap: wrap;
        justify-content: center;
    }

    .welcome-section {
        padding: 40px 20px;
    }

    .welcome-section h1 {
        font-size: 29px;
    }

    .welcome-section p {
        font-size: 15px;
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

<!-- HEADER -->

<header class="header-nav">

    <a href="patient.jsp" class="logo">✚ <span>Heal</span> Hub</a>

    <nav class="nav-links">
        <a href="patient.jsp">User Home</a>
        <a href="viewprofile">User Info</a>
        <a href="logout">Logout</a>
    </nav>

</header>

<!-- FLOATING ICONS -->

<div class="floating-icon icon-one">✧</div>
<div class="floating-icon icon-two">♡</div>
<div class="floating-icon icon-three">✦</div>
<div class="floating-icon icon-four">✚</div>

<!-- CENTERED WELCOME SECTION -->

<main>

    <section class="welcome-section">

        <div class="welcome-icon">✚</div>

        <h1>
            Welcome,
            <span><%= session.getAttribute("name") != null ? session.getAttribute("name") : "Patient User" %></span>!
        </h1>

        <p>
            Manage your account records and inspect your medical details.
            Heal Hub makes your healthcare experience simple, organized
            and convenient.
        </p>

    </section>

</main>

<!-- FOOTER -->

<footer>
    © 2026 Heal Hub. All Rights Reserved.
</footer>

</body>
</html>