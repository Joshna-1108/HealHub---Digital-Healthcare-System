<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Admin Home - Heal Hub</title>

    <style>
        :root {
            --bg: #080f1c;
            --surface: #111c2d;
            --cyan: #35d5e8;
            --blue: #568cff;
            --silver: #c6d4e2;
            --text: #edf5ff;
            --muted: #a5b5c9;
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
                radial-gradient(circle at 15% 35%,
                    rgba(53,213,232,0.12), transparent 30%),
                radial-gradient(circle at 85% 65%,
                    rgba(198,212,226,0.10), transparent 32%),
                linear-gradient(135deg,
                    #080f1c, #101d30, #080f1c);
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

        .nav-links .btn-danger {
            background: rgba(255,75,75,0.12);
            color: #ff8585;
            padding: 9px 17px;
            border: 1px solid rgba(255,75,75,0.25);
            border-radius: 7px;
            transition: 0.3s ease;
        }

        .nav-links .btn-danger:hover {
            background: #e74c4c;
            color: white;
            border-color: #ff8585;
            box-shadow: 0 0 18px rgba(231,76,76,0.4);
            transform: translateY(-2px);
        }

        /* MAIN BACKGROUND */

        .main-content {
            flex: 1;
            min-height: 75vh;
            display: flex;
            justify-content: center;
            align-items: center;
            text-align: center;
            position: relative;
            overflow: hidden;
            padding: 50px 20px;
        }

        /* SILVER BACKGROUND EFFECTS */

        .silver-glow {
            position: absolute;
            width: 450px;
            height: 450px;
            border-radius: 50%;
            background: radial-gradient(circle,
                rgba(198,212,226,0.12),
                rgba(53,213,232,0.04),
                transparent 70%);
            filter: blur(35px);
        }

        .silver-line {
            position: absolute;
            width: 100%;
            height: 1px;
            top: 35%;
            left: 0;
            background: linear-gradient(
                90deg,
                transparent,
                rgba(198,212,226,0.25),
                rgba(53,213,232,0.3),
                transparent
            );
        }

        /* DECORATIVE SYMBOLS */

        .floating-icon {
            position: absolute;
            color: rgba(198,212,226,0.13);
            pointer-events: none;
            user-select: none;
        }

        .icon-one {
            top: 17%;
            left: 12%;
            font-size: 55px;
        }

        .icon-two {
            bottom: 16%;
            right: 13%;
            font-size: 65px;
            color: rgba(53,213,232,0.13);
        }

        .icon-three {
            top: 22%;
            right: 19%;
            font-size: 35px;
        }

        .icon-four {
            bottom: 20%;
            left: 19%;
            font-size: 40px;
            color: rgba(86,140,255,0.13);
        }

        /* WELCOME CONTENT */

        .welcome-content {
            position: relative;
            z-index: 2;
            max-width: 850px;
        }

        .welcome-content h2 {
            font-size: 49px;
            color: white;
            margin-bottom: 23px;
            font-weight: 700;
            letter-spacing: 0.5px;
            transition: 0.3s ease;
        }

        .welcome-content h2:hover {
            text-shadow: 0 0 20px rgba(198,212,226,0.3);
        }

        .welcome-content h2 span {
            background: linear-gradient(
                90deg,
                #35d5e8,
                #c6d4e2,
                #568cff
            );
            background-clip: text;
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
        }

        .welcome-content p {
            font-size: 16px;
            color: var(--muted);
            line-height: 2;
            letter-spacing: 0.3px;
        }

        /* DECORATIVE UNDERLINE */

        .welcome-line {
            width: 90px;
            height: 3px;
            background: linear-gradient(
                90deg,
                var(--cyan),
                var(--silver),
                var(--blue)
            );
            margin: 30px auto 0;
            border-radius: 10px;
            box-shadow: 0 0 12px rgba(198,212,226,0.3);
            transition: 0.3s ease;
        }

        .welcome-content:hover .welcome-line {
            width: 150px;
            box-shadow: 0 0 20px rgba(53,213,232,0.5);
        }

        /* FOOTER */

        footer {
            background: #101d30;
            color: #dce6f2;
            text-align: center;
            padding: 23px 15px;
            font-size: 14px;
            border-top: 1px solid rgba(255,255,255,0.12);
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

            .welcome-content h2 {
                font-size: 34px;
            }

            .welcome-content p {
                font-size: 14px;
            }

            .floating-icon {
                opacity: 0.5;
            }
        }

        @media(max-width: 480px) {
            .logo {
                font-size: 23px;
            }

            .welcome-content h2 {
                font-size: 29px;
            }

            .welcome-content p {
                font-size: 13px;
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

            <a href="viewpatients">Patients List</a>

            <a href="search.jsp">Search Patient</a>

            <a href="logout" class="btn-danger">Logout</a>

        </nav>

    </header>

    <!-- ADMIN HOME PAGE -->

    <main class="main-content">

        <!-- Background Decorations -->

        <div class="silver-glow"></div>

        <div class="silver-line"></div>

        <!-- Decorative Symbols -->

        <div class="floating-icon icon-one">✧</div>

        <div class="floating-icon icon-two">✚</div>

        <div class="floating-icon icon-three">♡</div>

        <div class="floating-icon icon-four">✦</div>

        <!-- Welcome Message -->

        <div class="welcome-content">

            <h2>Welcome, <span>Admin!</span></h2>

            <p>
                Manage registered patient information and access patient records with ease.<br>
                Search patient details and oversee healthcare information through Heal Hub.
            </p>

            <div class="welcome-line"></div>

        </div>

    </main>

    <!-- FOOTER -->

    <footer>
        © 2026 Heal Hub. All Rights Reserved.
    </footer>

</body>
</html>