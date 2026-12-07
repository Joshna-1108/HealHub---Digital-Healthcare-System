<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>

<head>

<meta charset="UTF-8">
<meta name="viewport" content="width=device-width, initial-scale=1.0">

<title>About Us - Heal Hub</title>

<style>

:root {
    --bg: #080f1c;
    --surface: #111c2d;
    --surface-light: #17263a;
    --cyan: #35d5e8;
    --blue: #568cff;
    --silver: #c7d2df;
    --text: #edf5ff;
    --muted: #9aadc3;
    --border: rgba(255,255,255,0.09);
}

* {
    margin: 0;
    padding: 0;
    box-sizing: border-box;
    font-family: 'Segoe UI', Arial, sans-serif;
}

body {
    min-height: 100vh;
    display: flex;
    flex-direction: column;
    color: var(--text);

    background:
        radial-gradient(ellipse at 50% 45%, rgba(199,210,223,0.12), transparent 42%),
        radial-gradient(ellipse at 15% 20%, rgba(53,213,232,0.09), transparent 35%),
        radial-gradient(ellipse at 85% 75%, rgba(86,140,255,0.09), transparent 35%),
        var(--bg);
}

/* =================================
   HOMEPAGE HEADER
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
    text-shadow:
        0 0 5px rgba(255,255,255,0.8),
        0 0 12px rgba(190,215,235,0.7);
}

.nav-links a:hover::after {
    width: 100%;
}

/* =================================
   MAIN
================================= */

.container {
    width: 90%;
    max-width: 1000px;
    margin: 38px auto;
    flex: 1;
}

/* =================================
   HERO
================================= */

.hero-section {
    position: relative;
    overflow: hidden;

    padding: 38px 40px;
    border-radius: 14px;

    background:
        linear-gradient(115deg,
            rgba(199,210,223,0.13),
            #101d32 50%,
            #172b48);

    border: 1px solid rgba(199,210,223,0.3);

    box-shadow:
        0 0 25px rgba(199,210,223,0.09),
        inset 0 0 25px rgba(86,140,255,0.05);

    transition: 0.3s ease;
}

.hero-section:hover {
    border-color: rgba(199,210,223,0.65);

    box-shadow:
        0 0 25px rgba(199,210,223,0.16),
        inset 0 0 25px rgba(86,140,255,0.07);
}

.hero-section::before {
    content: "";
    position: absolute;
    width: 280px;
    height: 280px;
    right: -90px;
    top: -140px;

    border-radius: 50%;
    border: 1px solid rgba(199,210,223,0.25);

    box-shadow:
        0 0 0 25px rgba(199,210,223,0.025),
        0 0 0 55px rgba(199,210,223,0.025),
        0 0 45px rgba(199,210,223,0.08);
}

.hero-section .tag {
    color: var(--cyan);
    font-size: 11px;
    letter-spacing: 2px;
    font-weight: 700;
    text-transform: uppercase;
}

.hero-section h2 {
    font-size: 34px;
    margin: 12px 0;
    letter-spacing: 0.4px;
    transition: 0.3s ease;
}

.hero-section h2:hover {
    color: var(--silver);
    text-shadow: 0 0 15px rgba(199,210,223,0.4);
}

.hero-section h2 span {
    color: var(--cyan);
}

.hero-section p {
    color: #b1c3d8;
    font-size: 14px;
    line-height: 1.8;
    max-width: 620px;
}

/* =================================
   ABOUT CONTENT
================================= */

.about-content {
    padding: 30px 5px;
}

.section-tag {
    color: var(--cyan);
    font-size: 11px;
    font-weight: 700;
    letter-spacing: 2px;
    text-transform: uppercase;
    margin-bottom: 8px;
}

.about-content h3 {
    font-size: 21px;
    margin-bottom: 12px;
    color: #f1f6ff;
}

.description {
    color: var(--muted);
    font-size: 14px;
    line-height: 1.9;
    max-width: 900px;
}

/* =================================
   FEATURE CARDS
================================= */

.features-section {
    margin-top: 28px;
}

.features-section h3 {
    margin-bottom: 17px;
}

.card-grid {
    display: grid;
    grid-template-columns: repeat(2, 1fr);
    gap: 15px;
}

.feature-card {
    display: flex;
    gap: 14px;
    align-items: flex-start;

    padding: 19px;

    background: linear-gradient(
        135deg,
        rgba(23,38,58,0.95),
        rgba(14,26,43,0.95)
    );

    border: 1px solid var(--border);
    border-radius: 10px;

    transition: 0.3s ease;
}

.feature-card:hover {
    transform: translateY(-4px);

    border-color: rgba(199,210,223,0.6);

    box-shadow:
        0 8px 25px rgba(0,0,0,0.25),
        0 0 18px rgba(199,210,223,0.13);
}

.feature-icon {
    min-width: 39px;
    height: 39px;

    display: flex;
    align-items: center;
    justify-content: center;

    background: linear-gradient(
        135deg,
        rgba(199,210,223,0.18),
        rgba(86,140,255,0.16)
    );

    border: 1px solid rgba(199,210,223,0.3);
    border-radius: 8px;

    font-size: 18px;
    transition: 0.3s ease;
}

.feature-card:hover .feature-icon {
    border-color: var(--silver);
    box-shadow: 0 0 12px rgba(199,210,223,0.25);
}

.feature-card h4 {
    color: #eaf5ff;
    font-size: 14px;
    margin-bottom: 6px;
}

.feature-card p {
    color: #91a6bd;
    font-size: 12px;
    line-height: 1.7;
}

/* =================================
   VISION
================================= */

.closing-note {
    margin-top: 25px;
    padding: 17px 20px;

    border-left: 3px solid var(--silver);
    border-radius: 5px;

    background: linear-gradient(
        90deg,
        rgba(199,210,223,0.12),
        rgba(53,213,232,0.025)
    );

    color: #afc2d6;
    font-size: 13px;
    line-height: 1.8;
}

.closing-note strong {
    color: var(--silver);
}

/* =================================
   FOOTER
================================= */

footer {
    margin-top: auto;
    padding: 22px;

    background: #0b1422;

    border-top: 1px solid rgba(199,210,223,0.2);

    text-align: center;
    color: var(--silver);
    font-size: 13px;
}

/* =================================
   RESPONSIVE
================================= */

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
}

@media(max-width: 650px) {

    .container {
        width: 93%;
        margin: 24px auto;
    }

    .hero-section {
        padding: 30px 23px;
    }

    .hero-section h2 {
        font-size: 27px;
    }

    .about-content {
        padding: 25px 5px;
    }

    .card-grid {
        grid-template-columns: 1fr;
    }
}

</style>

</head>

<body>

    <!-- HOMEPAGE HEADER -->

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


    <!-- MAIN CONTENT -->

    <div class="container">

        <section class="hero-section">

            <div class="tag">Digital Healthcare System</div>

            <h2>Intro <span>Heal Hub</span></h2>

            <p>
                A smarter way to connect patients and healthcare
                administration. Making healthcare management simpler,
                organized and more accessible through technology.
            </p>

        </section>


        <section class="about-content">

            <div class="section-tag">Who We Are</div>

            <h3>About Heal Hub</h3>

            <p class="description">

                Heal Hub is a digital healthcare management system
                designed to simplify the way patients and hospital
                administrators manage healthcare information.
                The platform provides patient registration,
                profile management and organized patient records,
                helping make hospital administration more efficient
                and convenient.

            </p>


            <div class="features-section">

                <div class="section-tag">Our Capabilities</div>

                <h3>System Features</h3>

                <div class="card-grid">


                    <div class="feature-card">

                        <div class="feature-icon">✚</div>

                        <div>

                            <h4>Patient Registration</h4>

                            <p>
                                Simple patient account creation and
                                personal information management.
                            </p>

                        </div>

                    </div>


                    <div class="feature-card">

                        <div class="feature-icon">⚙️</div>

                        <div>

                            <h4>Admin Management</h4>

                            <p>
                                Dedicated administrative access for
                                managing patient information.
                            </p>

                        </div>

                    </div>


                    <div class="feature-card">

                        <div class="feature-icon">♡</div>

                        <div>

                            <h4>Patient Records</h4>

                            <p>
                                Organized patient information with
                                convenient record searching.
                            </p>

                        </div>

                    </div>


                    <div class="feature-card">

                        <div class="feature-icon">✧</div>

                        <div>

                            <h4>Appointment Management</h4>

                            <p>
                                Supporting a convenient appointment
                                management experience.
                            </p>

                        </div>

                    </div>


                </div>

            </div>


            <div class="closing-note">

                <strong>Our Vision:</strong>

                To make healthcare management more accessible,
                organized and patient-friendly through technology.

            </div>

        </section>

    </div>


    <!-- FOOTER -->

    <footer>

        © 2026 Heal Hub. All Rights Reserved.

    </footer>

</body>

</html>