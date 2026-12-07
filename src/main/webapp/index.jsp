<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html lang="en">
<head>
<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>Heal Hub - Digital Healthcare System</title>

<style>

/* =================================
   GLOBAL THEME
================================= */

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
    --text-muted: #34536b;

    --white: #ffffff;
    --silver: #e8f0f6;
    --silver-border: #a9c6d9;
}

* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
    font-family: 'Segoe UI', Arial, sans-serif;
    scroll-behavior: smooth;
}

body {
    background: var(--sky-bg);
    color: var(--text-dark);
    overflow-x: hidden;
}

/* =================================
   HEADER
================================= */

.header-nav {
    width: 100%;
    min-height: 75px;
    padding: 15px 7%;

    display: flex;
    align-items: center;
    justify-content: space-between;

    background: var(--navy);
    border-bottom: 1px solid rgba(255,255,255,0.15);

    position: sticky;
    top: 0;
    z-index: 1000;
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
   FLOATING HEALTHCARE ICONS
================================= */

.floating-icon {
    position: absolute;
    color: rgba(37,136,199,0.22);
    pointer-events: none;
    user-select: none;
    z-index: 1;
    animation: floatAndRotate 7s ease-in-out infinite;
}

/* Original icons */

.icon-one {
    top: 15%;
    right: 12%;
    font-size: 55px;
}

.icon-two {
    top: 65%;
    right: 8%;
    font-size: 38px;
    animation-delay: 1s;
}

.icon-three {
    top: 25%;
    left: 8%;
    font-size: 35px;
    animation-delay: 2s;
}

.icon-four {
    bottom: 12%;
    left: 15%;
    font-size: 45px;
    animation-delay: 3s;
}

/* Additional icons */

.icon-five {
    top: 10%;
    left: 28%;
    font-size: 32px;
    animation-delay: 1.5s;
}

.icon-six {
    top: 35%;
    right: 25%;
    font-size: 42px;
    animation-delay: 2.5s;
}

.icon-seven {
    top: 48%;
    left: 5%;
    font-size: 38px;
    animation-delay: 0.8s;
}

.icon-eight {
    top: 80%;
    right: 18%;
    font-size: 34px;
    animation-delay: 3.2s;
}

.icon-nine {
    top: 20%;
    right: 42%;
    font-size: 27px;
    animation-delay: 1.8s;
}

.icon-ten {
    top: 72%;
    left: 35%;
    font-size: 40px;
    animation-delay: 2.2s;
}

.icon-eleven {
    top: 42%;
    right: 5%;
    font-size: 30px;
    animation-delay: 3.5s;
}

.icon-twelve {
    top: 90%;
    left: 48%;
    font-size: 35px;
    animation-delay: 1.2s;
}

.icon-thirteen {
    top: 8%;
    right: 30%;
    font-size: 28px;
    animation-delay: 2.8s;
}

.icon-fourteen {
    top: 58%;
    right: 38%;
    font-size: 36px;
    animation-delay: 0.5s;
}

.icon-fifteen {
    top: 30%;
    left: 42%;
    font-size: 31px;
    animation-delay: 3.8s;
}

.icon-sixteen {
    top: 85%;
    left: 8%;
    font-size: 29px;
    animation-delay: 1.7s;
}

.icon-seventeen {
    top: 55%;
    right: 15%;
    font-size: 43px;
    animation-delay: 2.7s;
}

.icon-eighteen {
    top: 12%;
    left: 60%;
    font-size: 33px;
    animation-delay: 3.4s;
}

@keyframes floatAndRotate {
    0%, 100% {
        transform: translateY(0) rotate(0deg);
        opacity: 0.35;
    }

    50% {
        transform: translateY(-25px) rotate(12deg);
        opacity: 0.8;
    }
}

/* =================================
   HERO SECTION
================================= */

.hero {
    min-height: 570px;
    padding: 90px 8%;

    display: flex;
    align-items: center;
    justify-content: center;

    position: relative;
    overflow: hidden;

    background: var(--sky-bg);
}

.hero-content {
    max-width: 850px;
    text-align: center;
    position: relative;
    z-index: 2;

    animation: welcomeReveal 1.2s ease-out both;
}

.welcome-label {
    display: inline-block;
    color: var(--blue-dark);
    font-size: 15px;
    font-weight: 800;
    letter-spacing: 4px;
    margin-bottom: 22px;

    animation: labelReveal 1s ease-out both;
}

.hero h1 {
    font-size: clamp(42px, 6vw, 68px);
    line-height: 1.15;
    color: #102d46;
    font-weight: 800;
    margin-bottom: 25px;

    animation: headingReveal 1.2s ease-out both;
}

.hero h1 span {
    color: var(--blue-dark);
}

.hero p {
    max-width: 760px;
    margin: 0 auto 35px;

    color: #294a63;
    font-size: 18px;
    font-weight: 500;
    line-height: 1.9;

    animation: paragraphReveal 1.5s ease-out both;
}

/* =================================
   HERO BUTTON
================================= */

.discover-btn {
    display: inline-block;
    padding: 15px 32px;

    position: relative;
    overflow: hidden;

    background: var(--blue-dark);
    color: var(--white);

    font-size: 16px;
    font-weight: 700;

    border-radius: 30px;
    border: 1px solid var(--blue-dark);

    text-decoration: none;
    transition: all 0.35s ease;

    animation: buttonReveal 1.8s ease-out both;
}

.discover-btn::before {
    content: "";
    position: absolute;
    top: 0;
    left: -120%;

    width: 60%;
    height: 100%;

    background: rgba(255,255,255,0.4);
    transform: skewX(-25deg);

    transition: 0.7s ease;
}

.discover-btn:hover::before {
    left: 150%;
}

.discover-btn:hover {
    background: #104e7b;
    border-color: var(--silver);

    transform: translateY(-6px);

    box-shadow:
        0 0 12px rgba(255,255,255,0.7),
        0 0 22px rgba(110,170,210,0.4);
}

/* =================================
   HERO ANIMATIONS
================================= */

@keyframes welcomeReveal {
    from {
        opacity: 0;
        transform: translateY(40px);
    }

    to {
        opacity: 1;
        transform: translateY(0);
    }
}

@keyframes headingReveal {
    from {
        opacity: 0;
        transform: translateX(-35px);
    }

    to {
        opacity: 1;
        transform: translateX(0);
    }
}

@keyframes paragraphReveal {
    from {
        opacity: 0;
        transform: translateY(25px);
    }

    to {
        opacity: 1;
        transform: translateY(0);
    }
}

@keyframes labelReveal {
    from {
        opacity: 0;
        letter-spacing: 10px;
    }

    to {
        opacity: 1;
        letter-spacing: 4px;
    }
}

@keyframes buttonReveal {
    from {
        opacity: 0;
        transform: translateY(20px);
    }

    to {
        opacity: 1;
        transform: translateY(0);
    }
}

/* =================================
   HIGHLIGHTS SECTION
================================= */

.trust-strip {
    padding: 55px 8%;
    background: var(--sky-bg);

    display: grid;
    grid-template-columns: repeat(3, 1fr);
    gap: 28px;
}

.trust-item {
    padding: 35px 25px;
    text-align: center;

    background: var(--sky-card);

    border: 1px solid var(--silver-border);
    border-radius: 18px;

    position: relative;
    overflow: hidden;

    transition: all 0.4s ease;
}

.trust-item::after {
    content: "";
    position: absolute;
    top: 0;
    left: -120%;

    width: 60%;
    height: 100%;

    background: linear-gradient(
        110deg,
        transparent,
        rgba(255,255,255,0.7),
        transparent
    );

    transform: skewX(-25deg);
    transition: 0.7s ease;
    pointer-events: none;
}

.trust-item:hover::after {
    left: 150%;
}

.trust-item::before {
    content: "";
    position: absolute;

    width: 0;
    height: 3px;

    top: 0;
    left: 50%;

    background: linear-gradient(
        90deg,
        #b7c7d5,
        #ffffff,
        #aebdca
    );

    transform: translateX(-50%);
    transition: width 0.4s ease;
}

.trust-item:hover::before {
    width: 100%;
}

.trust-icon {
    font-size: 36px;
    color: var(--blue-dark);
    margin-bottom: 18px;

    display: inline-block;
    transition: all 0.4s ease;
}

.trust-item h3 {
    font-size: 21px;
    color: #14547e;
    margin-bottom: 12px;
    font-weight: 750;
}

.trust-item p {
    font-size: 15px;
    color: #294a63;
    font-weight: 500;
    line-height: 1.7;
}

.trust-item:hover {
    transform: translateY(-12px);

    background: var(--sky-hover);

    border: 1px solid #ffffff;

    box-shadow:
        0 0 8px rgba(255,255,255,0.8),
        0 0 18px rgba(192,210,225,0.7),
        0 12px 28px rgba(37,105,150,0.18);
}

.trust-item:hover .trust-icon {
    transform: scale(1.2) rotate(10deg);
    color: #104e7b;
}

.trust-item:nth-child(1) {
    animation: welcomeReveal 0.9s ease-out 0.2s both;
}

.trust-item:nth-child(2) {
    animation: welcomeReveal 0.9s ease-out 0.4s both;
}

.trust-item:nth-child(3) {
    animation: welcomeReveal 0.9s ease-out 0.6s both;
}

/* =================================
   SERVICES SECTION
================================= */

.services {
    padding: 80px 8%;
    background: var(--sky-bg);
    text-align: center;
}

.section-title {
    display: inline-block;
    position: relative;

    font-size: 36px;
    color: #102d46;
    font-weight: 800;

    margin-bottom: 15px;
    padding-bottom: 13px;
}

.section-title span {
    color: var(--blue-dark);
}

.section-title::after {
    content: "";
    position: absolute;

    width: 65%;
    height: 3px;

    left: 17.5%;
    bottom: 0;

    background: linear-gradient(
        90deg,
        transparent,
        #aebdca,
        #ffffff,
        #aebdca,
        transparent
    );

    border-radius: 10px;
    animation: silverLine 3s ease-in-out infinite;
}

@keyframes silverLine {
    0%, 100% {
        opacity: 0.55;
        transform: scaleX(0.75);
    }

    50% {
        opacity: 1;
        transform: scaleX(1);
    }
}

.section-subtitle {
    color: #34536b;
    font-size: 16px;
    font-weight: 500;
    margin-bottom: 45px;
}

.service-container {
    display: grid;
    grid-template-columns: repeat(3, 1fr);
    gap: 28px;
}

.service-card {
    padding: 35px 25px;

    background: var(--sky-card);

    border: 1px solid var(--silver-border);
    border-radius: 18px;

    position: relative;
    overflow: hidden;

    transition: all 0.4s ease;
}

.service-card::after {
    content: "";
    position: absolute;
    top: 0;
    left: -120%;

    width: 60%;
    height: 100%;

    background: linear-gradient(
        110deg,
        transparent,
        rgba(255,255,255,0.7),
        transparent
    );

    transform: skewX(-25deg);
    transition: 0.7s ease;
    pointer-events: none;
}

.service-card:hover::after {
    left: 150%;
}

.service-card:hover {
    transform: translateY(-12px);

    border: 1px solid #ffffff;

    background: var(--sky-hover);

    box-shadow:
        0 0 8px rgba(255,255,255,0.8),
        0 0 18px rgba(192,210,225,0.7),
        0 12px 28px rgba(37,105,150,0.18);
}

.service-icon {
    font-size: 40px;
    color: var(--blue-dark);
    margin-bottom: 20px;

    display: inline-block;
    transition: 0.4s ease;
}

.service-card:hover .service-icon {
    transform: scale(1.2) rotate(10deg);
    color: #104e7b;
}

.service-card h3 {
    color: #14547e;
    font-size: 21px;
    font-weight: 750;
    margin-bottom: 15px;
}

.service-card p {
    color: #294a63;
    font-weight: 500;
    line-height: 1.7;
    font-size: 15px;
}

/* =================================
   CONTACT SECTION
================================= */

.contact-banner {
    padding: 65px 8%;
    text-align: center;
    background: var(--sky-bg);

    position: relative;
}

.contact-banner h2 {
    color: #102d46;
    font-size: 30px;
    font-weight: 800;
    margin-bottom: 15px;

    transition: 0.35s ease;
}

.contact-banner:hover h2 {
    color: var(--blue-dark);
    text-shadow: 0 0 12px rgba(255,255,255,0.8);
}

.contact-banner p {
    color: #294a63;
    font-size: 16px;
    font-weight: 500;
    margin-bottom: 25px;
}

.contact-btn {
    display: inline-block;
    padding: 13px 30px;

    position: relative;
    overflow: hidden;

    border: 2px solid var(--blue-dark);
    border-radius: 25px;

    color: var(--blue-dark);
    text-decoration: none;
    font-weight: 700;

    transition: 0.35s ease;
}

.contact-btn::before {
    content: "";
    position: absolute;
    top: 0;
    left: -120%;

    width: 60%;
    height: 100%;

    background: rgba(255,255,255,0.4);

    transform: skewX(-25deg);
    transition: 0.7s ease;
}

.contact-btn:hover::before {
    left: 150%;
}

.contact-btn:hover {
    background: var(--blue-dark);
    color: var(--white);

    border-color: #ffffff;

    transform: translateY(-5px);

    box-shadow:
        0 0 12px rgba(255,255,255,0.7),
        0 0 22px rgba(110,170,210,0.4);
}

/* =================================
   FOOTER
================================= */

footer {
    padding: 23px 15px;
    text-align: center;

    background: var(--navy);

    border-top: 1px solid rgba(255,255,255,0.12);

    color: #dce6f2;
    font-size: 14px;
}

/* =================================
   RESPONSIVE DESIGN
================================= */

@media (max-width: 900px) {

    .trust-strip,
    .service-container {
        grid-template-columns: repeat(2, 1fr);
    }

    .hero {
        padding: 80px 6%;
    }
}

@media (max-width: 600px) {

    .header-nav {
        flex-direction: column;
        gap: 18px;
    }

    .nav-links {
        flex-wrap: wrap;
        justify-content: center;
        gap: 18px;
    }

    .hero {
        min-height: 520px;
        padding: 70px 6%;
    }

    .hero h1 {
        font-size: 40px;
    }

    .hero p {
        font-size: 16px;
    }

    .trust-strip,
    .service-container {
        grid-template-columns: 1fr;
    }

    .section-title {
        font-size: 29px;
    }

    .floating-icon {
        font-size: 24px !important;
    }
}

/* =================================
   REDUCED MOTION ACCESSIBILITY
================================= */

@media (prefers-reduced-motion: reduce) {

    *,
    *::before,
    *::after {
        animation-duration: 0.01ms !important;
        animation-iteration-count: 1 !important;
        scroll-behavior: auto !important;
        transition-duration: 0.01ms !important;
    }
}

</style>
</head>

<body>

<!-- =================================
     HEADER
================================= -->

<header class="header-nav">

    <a href="index.jsp" class="logo">
        ✚ <span>Heal</span> Hub
    </a>

    <nav class="nav-links">

        <a href="index.jsp">Home</a>
        <a href="login.jsp">Login</a>
        <a href="register.jsp">Register</a>
        <a href="aboutus.jsp">About Us</a>
        <a href="contactus.jsp">Contact Us</a>

    </nav>

</header>


<!-- =================================
     HERO / WELCOME SECTION
================================= -->

<section class="hero">

    <!-- Original floating icons -->

    <div class="floating-icon icon-one">✚</div>
    <div class="floating-icon icon-two">♡</div>
    <div class="floating-icon icon-three">✧</div>
    <div class="floating-icon icon-four">✦</div>

    <!-- Additional floating icons -->

    <div class="floating-icon icon-five">✚</div>
    <div class="floating-icon icon-six">♡</div>
    <div class="floating-icon icon-seven">✧</div>
    <div class="floating-icon icon-eight">✦</div>
    <div class="floating-icon icon-nine">+</div>
    <div class="floating-icon icon-ten">✚</div>
    <div class="floating-icon icon-eleven">♡</div>
    <div class="floating-icon icon-twelve">✧</div>
    <div class="floating-icon icon-thirteen">✦</div>
    <div class="floating-icon icon-fourteen">+</div>
    <div class="floating-icon icon-fifteen">✚</div>
    <div class="floating-icon icon-sixteen">♡</div>
    <div class="floating-icon icon-seventeen">✧</div>
    <div class="floating-icon icon-eighteen">✦</div>

    <div class="hero-content">

        <div class="welcome-label">
            WELCOME TO HEAL HUB
        </div>

        <h1>
            Your Health,<br>
            <span>Our Priority.</span>
        </h1>

        <p>
            Better healthcare begins with better management.
            Heal Hub brings patients and healthcare administration
            together through a simple, organized and convenient
            digital healthcare experience.
        </p>

        <a href="aboutus.jsp" class="discover-btn">
            Discover Heal Hub →
        </a>

    </div>

</section>


<!-- =================================
     HIGHLIGHTS SECTION
================================= -->

<section class="trust-strip">

    <div class="trust-item">

        <div class="trust-icon">♡</div>

        <h3>Patient First</h3>

        <p>
            Focused on convenient patient experiences
        </p>

    </div>

    <div class="trust-item">

        <div class="trust-icon">✧</div>

        <h3>Organized Care</h3>

        <p>
            Structured healthcare information management
        </p>

    </div>

    <div class="trust-item">

        <div class="trust-icon">✚</div>

        <h3>Digital Access</h3>

        <p>
            Convenient access to healthcare services
        </p>

    </div>

</section>


<!-- =================================
     SERVICES SECTION
================================= -->

<section class="services">

    <h2 class="section-title">
        Our <span>Services</span>
    </h2>

    <p class="section-subtitle">
        Making healthcare management simpler and more accessible.
    </p>

    <div class="service-container">

        <div class="service-card">

            <div class="service-icon">♡</div>

            <h3>Patient Management</h3>

            <p>
                Convenient patient registration and
                organized patient information management.
            </p>

        </div>

        <div class="service-card">

            <div class="service-icon">✚</div>

            <h3>Healthcare Administration</h3>

            <p>
                Dedicated administrative access for
                managing healthcare information efficiently.
            </p>

        </div>

        <div class="service-card">

            <div class="service-icon">✧</div>

            <h3>Digital Records</h3>

            <p>
                Organized patient records with convenient
                access to healthcare information.
            </p>

        </div>

    </div>

</section>


<!-- =================================
     CONTACT SECTION
================================= -->

<section class="contact-banner">

    <h2>Healthcare Made Simpler</h2>

    <p>
        Have questions? Connect with the Heal Hub support team.
    </p>

    <a href="contactus.jsp" class="contact-btn">
        Contact Us →
    </a>

</section>


<!-- =================================
     FOOTER
================================= -->

<footer>

    © 2026 Heal Hub. All Rights Reserved.

</footer>


</body>
</html>