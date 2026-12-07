<!--
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Contact Us - Healthcare Management</title>
<style>
    :root {
        --primary-color: #0d6efd;
        --secondary-color: #0b5ed7;
        --dark-bg: #1e293b;
        --light-bg: #f8fafc;
        --card-bg: #ffffff;
        --text-color: #334155;
        --border-color: #e2e8f0;
    }

    * {
        box-sizing: border-box;
        margin: 0;
        padding: 0;
        font-family: 'Inter', system-ui, -apple-system, sans-serif;
    }

    body {
        background-color: var(--light-bg);
        color: var(--text-color);
        min-height: 100vh;
        display: flex;
        flex-direction: column;
    }

    .header-nav {
        background-color: var(--dark-bg);
        padding: 1rem 2rem;
        display: flex;
        justify-content: space-between;
        align-items: center;
        box-shadow: 0 4px 6px -1px rgba(0, 0, 0, 0.1);
    }

    .header-nav h1 {
        color: #ffffff;
        font-size: 1.4rem;
        font-weight: 700;
        display: flex;
        align-items: center;
        gap: 0.5rem;
    }

    .header-nav nav a {
        color: #cbd5e1;
        text-decoration: none;
        margin-left: 1.5rem;
        font-weight: 500;
        transition: color 0.2s;
    }

    .header-nav nav a:hover {
        color: #ffffff;
    }

    .container {
        max-width: 1100px;
        margin: 2rem auto;
        padding: 0 1.5rem;
        flex: 1;
    }

    .hero-section {
        background: linear-gradient(135deg, #1e293b 0%, #0f172a 100%);
        color: white;
        padding: 3rem 2rem;
        border-radius: 12px;
        text-align: center;
        margin-bottom: 2rem;
    }

    .hero-section h2 {
        font-size: 2.2rem;
        margin-bottom: 0.75rem;
        color: #f8fafc;
    }

    .hero-section p {
        font-size: 1.1rem;
        color: #94a3b8;
        max-width: 600px;
        margin: 0 auto;
    }

    .card-grid {
        display: grid;
        grid-template-columns: repeat(auto-fit, minmax(300px, 1fr));
        gap: 1.5rem;
        margin-top: 1.5rem;
    }

    .card {
        background: var(--card-bg);
        border-radius: 10px;
        border: 1px solid var(--border-color);
        padding: 1.75rem;
        box-shadow: 0 2px 4px rgba(0, 0, 0, 0.05);
    }

    .card h3 {
        color: var(--dark-bg);
        font-size: 1.25rem;
        margin-bottom: 0.75rem;
    }

    .card p {
        color: #64748b;
        line-height: 1.5;
        font-size: 0.95rem;
        margin-bottom: 1.25rem;
    }

    .btn {
        display: inline-block;
        padding: 0.6rem 1.2rem;
        background-color: var(--primary-color);
        color: white;
        text-decoration: none;
        border-radius: 6px;
        font-weight: 600;
        font-size: 0.9rem;
        border: none;
        cursor: pointer;
        transition: background 0.2s;
    }

    .btn:hover {
        background-color: var(--secondary-color);
    }

    .btn-danger {
        background-color: #ef4444;
    }

    .btn-danger:hover {
        background-color: #dc2626;
    }

    .btn-warning {
        background-color: #f59e0b;
        color: white;
    }

    .btn-warning:hover {
        background-color: #d97706;
    }

    .form-card {
        max-width: 480px;
        margin: 2rem auto;
        background: white;
        border-radius: 10px;
        border: 1px solid var(--border-color);
        padding: 2rem;
        box-shadow: 0 4px 12px rgba(0, 0, 0, 0.05);
    }

    .form-card h2 {
        color: var(--dark-bg);
        text-align: center;
        margin-bottom: 1.5rem;
        font-size: 1.5rem;
    }

    .form-group {
        margin-bottom: 1.25rem;
    }

    .form-group label {
        display: block;
        font-size: 0.875rem;
        font-weight: 600;
        color: #475569;
        margin-bottom: 0.4rem;
    }

    .form-group input,
    .form-group select,
    .form-group textarea {
        width: 100%;
        padding: 0.65rem 0.8rem;
        border: 1px solid #cbd5e1;
        border-radius: 6px;
        font-size: 0.95rem;
    }

    .form-group input:focus,
    .form-group select:focus,
    .form-group textarea:focus {
        outline: none;
        border-color: var(--primary-color);
        box-shadow: 0 0 0 3px rgba(13, 110, 253, 0.15);
    }

    table {
        width: 100%;
        border-collapse: collapse;
        margin-top: 1rem;
        background: white;
        border-radius: 8px;
        overflow: hidden;
        border: 1px solid var(--border-color);
    }

    th,
    td {
        padding: 0.85rem 1rem;
        text-align: left;
        border-bottom: 1px solid var(--border-color);
        font-size: 0.925rem;
    }

    th {
        background-color: #f1f5f9;
        font-weight: 600;
        color: #334155;
    }

    tr:hover {
        background-color: #f8fafc;
    }

    footer {
        background-color: var(--dark-bg);
        color: #94a3b8;
        text-align: center;
        padding: 1.25rem;
        font-size: 0.875rem;
        margin-top: auto;
    }
</style>
</head>
<body>
    <header class="header-nav">
        <h1>🏥 Health Bridge</h1>
        <nav>
            <a href="index.jsp">Home</a>
            <a href="login.jsp">Login</a>
            <a href="register.jsp">Register</a>
            <a href="aboutus.jsp">About Us</a>
            <a href="contactus.jsp">Contact Us</a>
        </nav>
    </header>

    <div class="container">
        <div class="card" style="max-width: 600px; margin: 3rem auto; padding: 2.5rem;">
            <h2>Contact Emergency & Support Desk</h2>
            <div style="margin-top: 1.5rem; line-height: 2; color: #334155;">
                <p>📍 <strong>Hospital Address:</strong> CareHealth Hospital Road, Central District</p>
                <p>📞 <strong>Helpline Number:</strong> +91 1800-456-7890</p>
                <p>✉️ <strong>Support Email:</strong> contact@healthbridge.com</p>
                <p>⏰ <strong>OPD Hours:</strong> 24 Hours Active Service</p>
            </div>
        </div>
    </div>

    <footer>
        &copy; 2026 Health Bridge. All Rights Reserved.
    </footer>
</body>
</html>
-->






<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Contact Us - Heal Hub</title>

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
            box-sizing: border-box;
            margin: 0;
            padding: 0;
            font-family: 'Inter', system-ui, -apple-system, sans-serif;
        }

        body {
            background:
                radial-gradient(ellipse at 50% 48%,
                    rgba(199,210,223,0.15) 0%,
                    rgba(130,151,175,0.08) 22%,
                    rgba(53,213,232,0.035) 42%,
                    transparent 68%),
                var(--bg);
            color: var(--text);
            min-height: 100vh;
            display: flex;
            flex-direction: column;
        }

        .header-nav {
            background: rgba(17,28,45,0.95);
            padding: 1rem 2.5rem;
            display: flex;
            justify-content: space-between;
            align-items: center;
            border-bottom: 1px solid var(--border);
            box-shadow: 0 5px 25px rgba(0,0,0,0.3);
        }

        .header-nav h1 {
            color: var(--text);
            font-size: 1.5rem;
            font-weight: 700;
            display: flex;
            align-items: center;
            gap: 10px;
            transition: color 0.25s ease;
        }

        .header-nav h1:hover {
            color: var(--silver);
            text-shadow: 0 0 12px rgba(199,210,223,0.5);
        }

        .header-nav h1 span {
            color: var(--cyan);
        }

        .header-nav nav {
            display: flex;
            flex-wrap: wrap;
            gap: 25px;
        }

        .header-nav nav a {
            color: var(--muted);
            text-decoration: none;
            font-size: 0.95rem;
            font-weight: 500;
            transition: color 0.25s ease;
            position: relative;
        }

        .header-nav nav a:hover {
            color: var(--silver);
            text-shadow: 0 0 8px rgba(199,210,223,0.4);
        }

        .header-nav nav a::after {
            content: "";
            position: absolute;
            width: 0;
            height: 2px;
            bottom: -7px;
            left: 0;
            background: linear-gradient(90deg, var(--silver), var(--cyan));
            transition: width 0.25s ease;
        }

        .header-nav nav a:hover::after {
            width: 100%;
        }

        .container {
            width: 100%;
            max-width: 1100px;
            margin: auto;
            padding: 65px 25px;
            flex: 1;
            display: flex;
            align-items: center;
            justify-content: center;
        }

        .contact-card {
            width: 100%;
            max-width: 750px;
            padding: 40px;
            background: linear-gradient(
                145deg,
                rgba(199,210,223,0.10),
                var(--surface) 35%,
                var(--surface-light)
            );
            border: 1px solid rgba(199,210,223,0.22);
            border-radius: 16px;
            box-shadow:
                0 0 35px rgba(199,210,223,0.08),
                0 15px 40px rgba(0,0,0,0.3);
            transition: border-color 0.3s ease,
                        box-shadow 0.3s ease;
        }

        .contact-card:hover {
            border-color: rgba(199,210,223,0.65);
            box-shadow:
                0 0 18px rgba(199,210,223,0.18),
                0 15px 45px rgba(0,0,0,0.4);
        }

        .contact-card h2 {
            color: var(--silver);
            font-size: 1.55rem;
            margin-bottom: 30px;
            text-align: center;
            transition: text-shadow 0.25s ease;
        }

        .contact-card h2:hover {
            text-shadow: 0 0 12px rgba(199,210,223,0.5);
        }

        .contact-item {
            display: flex;
            align-items: center;
            gap: 18px;
            padding: 18px 15px;
            margin-bottom: 15px;
            background: rgba(255,255,255,0.025);
            border: 1px solid var(--border);
            border-radius: 10px;
            transition: background 0.25s ease,
                        border-color 0.25s ease,
                        box-shadow 0.25s ease;
        }

        .contact-item:hover {
            background: rgba(199,210,223,0.09);
            border-color: rgba(199,210,223,0.65);
            box-shadow: 0 0 15px rgba(199,210,223,0.13);
        }

        .contact-icon {
            min-width: 48px;
            height: 48px;
            display: flex;
            align-items: center;
            justify-content: center;
            background: rgba(53,213,232,0.09);
            border: 1px solid rgba(53,213,232,0.2);
            border-radius: 10px;
            font-size: 1.35rem;
            transition: background 0.25s ease,
                        border-color 0.25s ease,
                        box-shadow 0.25s ease;
        }

        .contact-item:hover .contact-icon {
            background: rgba(199,210,223,0.15);
            border-color: var(--silver);
            box-shadow: 0 0 12px rgba(199,210,223,0.25);
        }

        .contact-info strong {
            display: block;
            color: var(--text);
            font-size: 0.98rem;
            margin-bottom: 6px;
            transition: color 0.25s ease;
        }

        .contact-item:hover .contact-info strong {
            color: var(--silver);
        }

        .contact-info p {
            color: var(--muted);
            font-size: 0.95rem;
            line-height: 1.5;
            overflow-wrap: anywhere;
        }

        footer {
            background: #0b1422;
            color: var(--silver);
            text-align: center;
            padding: 22px;
            font-size: 0.875rem;
            border-top: 1px solid rgba(199,210,223,0.18);
            margin-top: auto;
        }

        @media (max-width: 768px) {
            .header-nav {
                flex-direction: column;
                gap: 20px;
                padding: 20px;
            }

            .header-nav nav {
                justify-content: center;
                gap: 18px;
            }

            .container {
                padding: 40px 18px;
            }

            .contact-card {
                padding: 22px;
            }

            .contact-item {
                gap: 12px;
            }
        }
    </style>
</head>

<body>

    <header class="header-nav">

        <h1>✚ <span>Heal</span> Hub</h1>

        <nav>
            <a href="index.jsp">Home</a>
            <a href="login.jsp">Login</a>
            <a href="register.jsp">Register</a>
            <a href="aboutus.jsp">About Us</a>
            <a href="contactus.jsp">Contact Us</a>
        </nav>

    </header>

    <div class="container">

        <div class="contact-card">

            <h2>Contact Emergency & Support Desk</h2>

            <div class="contact-item">
                <div class="contact-icon">📍</div>
                <div class="contact-info">
                    <strong>Hospital Address</strong>
                    <p>CareHealth Hospital Road, Central District</p>
                </div>
            </div>

            <div class="contact-item">
                <div class="contact-icon">📞</div>
                <div class="contact-info">
                    <strong>Helpline Number</strong>
                    <p>+91 1800-456-7890</p>
                </div>
            </div>

            <div class="contact-item">
                <div class="contact-icon">✉️</div>
                <div class="contact-info">
                    <strong>Support Email</strong>
                    <p>contact@healthbridge.com</p>
                </div>
            </div>

            <div class="contact-item">
                <div class="contact-icon">⏰</div>
                <div class="contact-info">
                    <strong>OPD Hours</strong>
                    <p>24 Hours Active Service</p>
                </div>
            </div>

        </div>

    </div>

    <footer>
        © 2026 Heal Hub. All Rights Reserved.
    </footer>

</body>
</html>