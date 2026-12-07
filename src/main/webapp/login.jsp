<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>

	<!DOCTYPE html>
	<html lang="en">

	<head>

	<meta charset="UTF-8">
	<meta name="viewport" content="width=device-width, initial-scale=1.0">

	<title>Login - Heal Hub</title>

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
	    box-sizing: border-box;
	    margin: 0;
	    padding: 0;
	    font-family: 'Segoe UI', Arial, sans-serif;
	    scroll-behavior: smooth;
	}

	body {
	    background: var(--sky-bg);
	    color: var(--text-dark);
	    min-height: 100vh;
	    display: flex;
	    flex-direction: column;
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
	   FLOATING BACKGROUND ICONS
	================================= */

	.background-icons {
	    position: fixed;
	    inset: 75px 0 0 0;
	    overflow: hidden;
	    pointer-events: none;
	    z-index: 0;
	}

	.floating-icon {
	    position: absolute;
	    color: rgba(37,136,199,0.22);
	    animation: floatAndRotate 7s ease-in-out infinite;
	    user-select: none;
	}

	.icon-one {
	    top: 10%;
	    left: 8%;
	    font-size: 45px;
	}

	.icon-two {
	    top: 18%;
	    right: 10%;
	    font-size: 40px;
	    animation-delay: 1s;
	}

	.icon-three {
	    top: 40%;
	    left: 5%;
	    font-size: 35px;
	    animation-delay: 2s;
	}

	.icon-four {
	    top: 65%;
	    right: 8%;
	    font-size: 48px;
	    animation-delay: 3s;
	}

	.icon-five {
	    top: 80%;
	    left: 15%;
	    font-size: 32px;
	    animation-delay: 1.5s;
	}

	.icon-six {
	    top: 25%;
	    left: 28%;
	    font-size: 30px;
	    animation-delay: 2.5s;
	}

	.icon-seven {
	    top: 55%;
	    right: 22%;
	    font-size: 38px;
	    animation-delay: 0.8s;
	}

	.icon-eight {
	    top: 85%;
	    right: 35%;
	    font-size: 34px;
	    animation-delay: 2.2s;
	}

	.icon-nine {
	    top: 12%;
	    right: 38%;
	    font-size: 28px;
	    animation-delay: 3s;
	}

	.icon-ten {
	    top: 72%;
	    left: 42%;
	    font-size: 40px;
	    animation-delay: 1.8s;
	}

	@keyframes floatAndRotate {

	    0%, 100% {
	        transform: translateY(0) rotate(0deg);
	        opacity: 0.35;
	    }

	    50% {
	        transform: translateY(-22px) rotate(12deg);
	        opacity: 0.8;
	    }
	}

	/* =================================
	   MAIN CONTAINER
	================================= */

	.container {
	    max-width: 1200px;
	    width: 100%;
	    margin: auto;
	    padding: 65px 20px;

	    flex: 1;

	    display: flex;
	    align-items: center;
	    justify-content: center;

	    position: relative;
	    z-index: 2;
	}

	/* =================================
	   LOGIN CARD
	================================= */

	.form-card {
	    width: 460px;
	    max-width: 100%;

	    padding: 42px 38px;

	    background: var(--navy);

	    border: 1px solid rgba(255,255,255,0.25);
	    border-radius: 20px;

	    position: relative;
	    overflow: hidden;

	    box-shadow:
	        0 15px 40px rgba(16,29,48,0.2),
	        0 0 15px rgba(255,255,255,0.25);

	    animation: cardReveal 1s ease-out both;

	    transition: border-color 0.4s ease,
	                box-shadow 0.4s ease;
	}

	/* Silver top border animation */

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
	        #aebdca,
	        #ffffff,
	        #aebdca
	    );

	    transition: width 0.5s ease;
	}

	.form-card:hover::before {
	    width: 100%;
	}

	/* Sliding shine removed from form */

	.form-card::after {
	    display: none;
	}

	.form-card:hover::after {
	    display: none;
	}

	/* Form hover glow */

	.form-card:hover {
	    border-color: var(--silver);

	    box-shadow:
	        0 0 12px rgba(255,255,255,0.55),
	        0 0 25px rgba(37,136,199,0.2),
	        0 18px 40px rgba(16,29,48,0.22);
	}

	/* =================================
	   STATIC MEDICAL PLUS ICON
	================================= */

	.login-icon {
	    width: 75px;
	    height: 75px;

	    margin: 0 auto 20px;

	    display: flex;
	    align-items: center;
	    justify-content: center;

	    background: rgba(53,188,216,0.12);

	    border: 1px solid rgba(255,255,255,0.3);
	    border-radius: 50%;

	    color: var(--cyan);
	    font-size: 36px;
	}

	/* =================================
	   FORM HEADING
	================================= */

	.form-card h2 {
	    color: #ffffff;
	    text-align: center;
	    margin-bottom: 12px;
	    font-size: 29px;
	    font-weight: 800;
	}

	.form-description {
	    text-align: center;
	    color: #c5d8e8;
	    font-size: 14px;
	    margin-bottom: 30px;
	}

	/* =================================
	   STATUS MESSAGE
	================================= */

	.status-message {
	    color: #ffffff;

	    background: rgba(53,188,216,0.14);

	    border: 1px solid rgba(53,188,216,0.5);

	    padding: 12px;
	    border-radius: 8px;

	    text-align: center;
	    font-size: 14px;

	    margin-bottom: 20px;
	}

	/* =================================
	   FORM GROUPS
	================================= */

	.form-group {
	    margin-bottom: 22px;
	    width: 100%;
	}

	.form-group label {
	    display: block;

	    font-size: 14px;
	    font-weight: 650;

	    color: #e1edf7;

	    margin-bottom: 9px;
	}

	/* =================================
	   INPUT FIELDS
	================================= */

	.form-group input {
	    display: block;
	    width: 100%;

	    padding: 14px 15px;

	    background: #f4faff;

	    border: 1px solid #9ebbd0;
	    border-radius: 8px;

	    color: var(--text-dark);
	    font-size: 15px;

	    outline: none;

	    transition: all 0.35s ease;
	}

	.form-group input::placeholder {
	    color: #718ba0;
	}

	.form-group input:focus {
	    background: #ffffff;

	    border-color: #ffffff;

	    box-shadow:
	        0 0 0 3px rgba(53,188,216,0.2),
	        0 0 12px rgba(255,255,255,0.25);

	    transform: translateY(-2px);
	}

	/* =================================
	   LOGIN BUTTON
	================================= */

	.btn {
	    display: block;
	    width: 100%;

	    padding: 14px 20px;

	    position: relative;
	    overflow: hidden;

	    background: var(--blue);
	    color: white;

	    border: 1px solid var(--blue);
	    border-radius: 8px;

	    font-size: 16px;
	    font-weight: 750;

	    cursor: pointer;

	    transition: all 0.35s ease;
	}

	/* Silver shine on button only */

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
	    background: var(--blue-dark);

	    border-color: #ffffff;

	    transform: translateY(-4px);

	    box-shadow:
	        0 0 12px rgba(255,255,255,0.65),
	        0 0 22px rgba(53,188,216,0.25);
	}

	.btn:active {
	    transform: scale(0.98);
	}

	/* =================================
	   CARD ENTRANCE ANIMATION
	================================= */

	@keyframes cardReveal {

	    from {
	        opacity: 0;
	        transform: translateY(45px) scale(0.96);
	    }

	    to {
	        opacity: 1;
	        transform: translateY(0) scale(1);
	    }
	}

	/* =================================
	   FOOTER
	================================= */

	footer {
	    background: var(--navy);

	    color: #dce6f2;

	    text-align: center;

	    padding: 23px 15px;

	    font-size: 14px;

	    border-top: 1px solid rgba(255,255,255,0.12);

	    margin-top: auto;

	    position: relative;
	    z-index: 2;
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
	        padding: 45px 18px;
	    }

	    .form-card {
	        width: 100%;
	        max-width: 450px;
	        padding: 35px 25px;
	    }

	    .floating-icon {
	        font-size: 25px !important;
	    }
	}

	/* =================================
	   REDUCED MOTION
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
	     FLOATING BACKGROUND ICONS
	================================= -->

	<div class="background-icons">

	    <div class="floating-icon icon-one">✚</div>
	    <div class="floating-icon icon-two">♡</div>
	    <div class="floating-icon icon-three">✧</div>
	    <div class="floating-icon icon-four">✦</div>
	    <div class="floating-icon icon-five">+</div>
	    <div class="floating-icon icon-six">✚</div>
	    <div class="floating-icon icon-seven">♡</div>
	    <div class="floating-icon icon-eight">✧</div>
	    <div class="floating-icon icon-nine">✦</div>
	    <div class="floating-icon icon-ten">+</div>

	</div>


	<!-- =================================
	     LOGIN CONTAINER
	================================= -->

	<div class="container">

	    <div class="form-card">

	        <div class="login-icon">
	            ✚
	        </div>

	        <h2>Account Login</h2>

	        <p class="form-description">
	            Welcome back! Login to access your Heal Hub account.
	        </p>

	        <form action="login">

	            <%

	                if(request.getAttribute("status") != null){

	            %>

	                <div class="status-message">
	                    <%= request.getAttribute("status") %>
	                </div>

	            <%

	                }

	            %>

	            <div class="form-group">

	                <label>Email</label>

	                <input
	                    type="text"
	                    name="email"
	                    placeholder="Enter your registered email"
	                    required
	                />

	            </div>


	            <div class="form-group">

	                <label>Password</label>

	                <input
	                    type="password"
	                    name="password"
	                    placeholder="Enter your password"
	                    required
	                />

	            </div>


	            <button type="submit" class="btn">
	                Login to Account →
	            </button>

	        </form>

	    </div>

	</div>


	<!-- =================================
	     FOOTER
	================================= -->

	<footer>

	    © 2026 Heal Hub. All Rights Reserved.

	</footer>

	</body>

	</html>