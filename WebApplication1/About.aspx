<%@ Page Title="" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="About.aspx.cs" Inherits="WebApplication1.About" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content4" ContentPlaceHolderID="ContentPlaceHolder3" runat="server">
</asp:Content>
<asp:Content ID="Content5" runat="server" ContentPlaceHolderID="ContentPlaceHolder1">
    <!DOCTYPE html>
    <html>
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Pizza Point - Delicious Pizzas</title>
        <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@4.6.0/dist/css/bootstrap.min.css">
        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.15.3/css/all.min.css">
        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/7.0.1/css/all.min.css" integrity="sha512-2SwdPD6INVrV/lHTZbO2nodKhrnDdJK9/kg2XD1r9uGqPo1cUbujc+IYdlYdEErWNu69gVcYgdxlmVmzTWnetw==" crossorigin="anonymous" referrerpolicy="no-referrer" />

        <style>
            :root {
                --primary: #e74c3c;
                --secondary: #2c3e50;
                --accent: #f39c12;
                --light: #ecf0f1;
            }

            body {
                font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
                background-color: #f5f5f5;
                color: #333;
            }

            .navbar {
                background-color: var(--secondary);
                box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);
            }

            .navbar-brand {
                font-weight: bold;
                color: var(--primary) !important;
                font-size: 1.8rem;
            }

            .hero-section {
                background: linear-gradient(rgba(0, 0, 0, 0.7), rgba(0, 0, 0, 0.7)), url('https://images.unsplash.com/photo-1513104890138-7c749659a591?ixlib=rb-1.2.1&auto=format&fit=crop&w=1350&q=80');
                background-size: cover;
                background-position: center;
                color: white;
                padding: 100px 0;
                margin-bottom: 40px;
            }

            .section-title {
                position: relative;
                margin-bottom: 30px;
                padding-bottom: 15px;
                text-align: center;
                color: var(--secondary);
            }

                .section-title:after {
                    content: '';
                    position: absolute;
                    bottom: 0;
                    left: 50%;
                    transform: translateX(-50%);
                    width: 80px;
                    height: 3px;
                    background-color: var(--primary);
                }

            .card {
                border: none;
                border-radius: 10px;
                overflow: hidden;
                box-shadow: 0 5px 15px rgba(0, 0, 0, 0.1);
                transition: transform 0.3s;
            }

                .card:hover {
                    transform: translateY(-5px);
                }

            .card-img-top {
                height: 200px;
                object-fit: cover;
            }

            .price-tag {
                position: absolute;
                top: 15px;
                right: 15px;
                background-color: var(--primary);
                color: white;
                padding: 5px 10px;
                border-radius: 20px;
                font-weight: bold;
            }

            .btn-primary {
                background-color: var(--primary);
                border-color: var(--primary);
            }

                .btn-primary:hover {
                    background-color: #c0392b;
                    border-color: #c0392b;
                }

            .btn-outline-primary {
                color: var(--primary);
                border-color: var(--primary);
            }

                .btn-outline-primary:hover {
                    background-color: var(--primary);
                    color: white;
                }

            .about-section {
                background-color: var(--light);
                padding: 60px 0;
            }

            .testimonial-card {
                background-color: white;
                border-radius: 10px;
                padding: 20px;
                box-shadow: 0 5px 15px rgba(0, 0, 0, 0.1);
                margin-bottom: 20px;
            }

            .testimonial-text {
                font-style: italic;
                margin-bottom: 10px;
            }

            .testimonial-author {
                font-weight: bold;
                color: var(--primary);
            }

            footer {
                background-color: var(--secondary);
                color: white;
                padding: 40px 0;
            }

            .footer-title {
                color: var(--primary);
                margin-bottom: 20px;
                font-weight: bold;
            }

            .social-icons a {
                color: white;
                font-size: 1.5rem;
                margin-right: 15px;
                transition: color 0.3s;
            }

                .social-icons a:hover {
                    color: var(--primary);
                }

            .opening-hours li {
                margin-bottom: 10px;
                list-style-type: none;
            }

            .menu-filter {
                margin-bottom: 30px;
                text-align: center;
            }

                .menu-filter button {
                    margin: 0 5px 10px;
                }

            .pizza-card {
                margin-bottom: 30px;
            :root {
            --primary: #e74c3c;
            --primary-dark: #c0392b;
            --secondary: #2c3e50;
            --accent: #f39c12;
            --light: #ecf0f1;
            --text: #333;
            --white: #ffffff;
            --shadow: 0 10px 30px rgba(0, 0, 0, 0.1);
            --transition: all 0.3s ease;
        }

        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background-color: #f9f9f9;
            color: var(--text);
            overflow-x: hidden;
        }

        /* Hero Section */
        .hero-section {
            position: relative;
            height: 100vh;
            min-height: 700px;
            display: flex;
            align-items: center;
            justify-content: center;
            background: linear-gradient(135deg, rgba(44, 62, 80, 0.9) 0%, rgba(231, 76, 60, 0.8) 100%);
            color: var(--white);
            overflow: hidden;
            padding: 0 20px;
        }

        .hero-background {
            position: absolute;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            z-index: -1;
            opacity: 0.2;
        }

        .pizza-bg {
            position: absolute;
            width: 150px;
            height: 150px;
            background: url('data:image/svg+xml;utf8,<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 100 100"><circle cx="50" cy="50" r="45" fill="%23f39c12" stroke="%23e74c3c" stroke-width="2"/><circle cx="35" cy="35" r="5" fill="%23e74c3c"/><circle cx="65" cy="35" r="5" fill="%23e74c3c"/><circle cx="50" cy="65" r="5" fill="%23e74c3c"/><path d="M50 10 L65 35 L50 65 L35 35 Z" fill="%23c0392b"/></svg>') no-repeat center;
            background-size: contain;
            animation: float 6s ease-in-out infinite;
        }

        .pizza-1 {
            top: 10%;
            left: 5%;
            animation-delay: 0s;
        }

        .pizza-2 {
            top: 20%;
            right: 10%;
            animation-delay: 2s;
            width: 100px;
            height: 100px;
        }

        .pizza-3 {
            bottom: 15%;
            left: 15%;
            animation-delay: 4s;
            width: 120px;
            height: 120px;
        }

        .pizza-4 {
            bottom: 10%;
            right: 5%;
            animation-delay: 1s;
            width: 80px;
            height: 80px;
        }

        @keyframes float {
            0%, 100% { transform: translateY(0) rotate(0deg); }
            50% { transform: translateY(-20px) rotate(10deg); }
        }

        .hero-content {
            text-align: center;
            max-width: 900px;
            z-index: 2;
            position: relative;
        }

        .hero-badge {
            display: inline-block;
            background-color: var(--accent);
            color: var(--secondary);
            padding: 10px 25px;
            border-radius: 50px;
            font-size: 0.9rem;
            font-weight: 700;
            letter-spacing: 2px;
            margin-bottom: 25px;
            text-transform: uppercase;
            box-shadow: var(--shadow);
            animation: pulse 2s infinite;
        }

        @keyframes pulse {
            0% { transform: scale(1); }
            50% { transform: scale(1.05); }
            100% { transform: scale(1); }
        }

        .hero-title {
            font-size: 4.5rem;
            font-weight: 800;
            margin-bottom: 20px;
            line-height: 1.1;
            text-shadow: 2px 2px 5px rgba(0, 0, 0, 0.3);
            animation: fadeInUp 1s ease-out;
        }

        .hero-subtitle {
            font-size: 1.5rem;
            margin-bottom: 40px;
            max-width: 600px;
            margin-left: auto;
            margin-right: auto;
            line-height: 1.6;
            animation: fadeInUp 1s ease-out 0.2s both;
        }

        .hero-buttons {
            display: flex;
            justify-content: center;
            gap: 20px;
            margin-bottom: 50px;
            animation: fadeInUp 1s ease-out 0.4s both;
        }

        .btn {
            display: inline-flex;
            align-items: center;
            padding: 15px 35px;
            border-radius: 50px;
            font-weight: 600;
            text-decoration: none;
            transition: var(--transition);
            font-size: 1.1rem;
            border: none;
            cursor: pointer;
            box-shadow: var(--shadow);
        }

        .btn-primary {
            background-color: var(--primary);
            color: var(--white);
        }

        .btn-primary:hover {
            background-color: var(--primary-dark);
            transform: translateY(-5px);
            box-shadow: 0 15px 25px rgba(0, 0, 0, 0.2);
        }

        .btn-secondary {
            background-color: transparent;
            color: var(--white);
            border: 2px solid var(--white);
        }

        .btn-secondary:hover {
            background-color: var(--white);
            color: var(--secondary);
            transform: translateY(-5px);
        }

        .btn i {
            margin-right: 10px;
            font-size: 1.2rem;
        }

        /* Hero Stats */
        .hero-stats {
            display: flex;
            justify-content: center;
            flex-wrap: wrap;
            gap: 30px;
            animation: fadeInUp 1s ease-out 0.6s both;
        }

        .stat-item {
            text-align: center;
            padding: 25px 20px;
            background: rgba(255, 255, 255, 0.1);
            border-radius: 15px;
            backdrop-filter: blur(10px);
            min-width: 160px;
            transition: var(--transition);
            border: 1px solid rgba(255, 255, 255, 0.2);
        }

        .stat-item:hover {
            transform: translateY(-10px);
            background: rgba(255, 255, 255, 0.15);
            box-shadow: 0 15px 30px rgba(0, 0, 0, 0.2);
        }

        .stat-number {
            font-size: 2.8rem;
            font-weight: 800;
            color: var(--accent);
            display: block;
            line-height: 1;
            margin-bottom: 10px;
        }

        .stat-label {
            font-size: 1rem;
            text-transform: uppercase;
            letter-spacing: 1.5px;
            font-weight: 600;
        }

        /* Scroll Indicator */
        .scroll-indicator {
            position: absolute;
            bottom: 30px;
            left: 50%;
            transform: translateX(-50%);
            color: var(--white);
            font-size: 1.5rem;
            animation: bounce 2s infinite;
            cursor: pointer;
        }

        @keyframes bounce {
            0%, 20%, 50%, 80%, 100% { transform: translateX(-50%) translateY(0); }
            40% { transform: translateX(-50%) translateY(-10px); }
            60% { transform: translateX(-50%) translateY(-5px); }
        }

        /* Media Queries */
        @media (max-width: 992px) {
            .hero-title {
                font-size: 3.5rem;
            }
            
            .hero-subtitle {
                font-size: 1.3rem;
            }
        }

        @media (max-width: 768px) {
            .hero-section {
                height: auto;
                min-height: 100vh;
                padding: 100px 20px 80px;
            }
            
            .hero-title {
                font-size: 2.8rem;
            }
            
            .hero-subtitle {
                font-size: 1.2rem;
            }
            
            .hero-buttons {
                flex-direction: column;
                align-items: center;
            }
            
            .btn {
                width: 100%;
                max-width: 280px;
                justify-content: center;
            }
            
            .hero-stats {
                gap: 15px;
            }
            
            .stat-item {
                min-width: 130px;
                padding: 20px 15px;
            }
            
            .stat-number {
                font-size: 2.2rem;
            }
        }

        @media (max-width: 576px) {
            .hero-title {
                font-size: 2.2rem;
            }
            
            .hero-subtitle {
                font-size: 1.1rem;
            }
            
            .hero-stats {
                gap: 10px;
            }
            
            .stat-item {
                min-width: calc(50% - 10px);
            }
        }

        /* Animation Keyframes */
        @keyframes fadeInUp {
            from {
                opacity: 0;
                transform: translateY(30px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }

        /* Particle Effect */
        .particles {
            position: absolute;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            z-index: 1;
            pointer-events: none;
        }

        .particle {
            position: absolute;
            width: 6px;
            height: 6px;
            background-color: rgba(255, 255, 255, 0.5);
            border-radius: 50%;
            animation: particle-float 15s infinite linear;
        }

        @keyframes particle-float {
            0% {
                transform: translateY(100vh) rotate(0deg);
                opacity: 0;
            }
            10% {
                opacity: 1;
            }
            90% {
                opacity: 1;
            }
            100% {
                transform: translateY(-100px) rotate(360deg);
                opacity: 0;
            }
        }
                }

        </style>
    </head>
</asp:Content>
<asp:Content ID="Content6" runat="server" ContentPlaceHolderID="ContentPlaceHolder2">
    <body>
        <!-- Navigation -->
        <nav class="navbar navbar-expand-lg navbar-dark sticky-top">
            <div class="container">
                <a class="navbar-brand" href="Default.aspx"><i class="fas fa-pizza-slice"></i>Pizza Point </a>
                <button class="navbar-toggler" type="button" data-toggle="collapse" data-target="#navbarNav">
                    <span class="navbar-toggler-icon"></span>
                </button>
                <div class="collapse navbar-collapse" id="navbarNav">
                    <ul class="navbar-nav ml-auto">
                        <li class="nav-item active"><a class="nav-link" href="Home.aspx">Home</a> </li>
                        <li class="nav-item"><a class="nav-link" href="Menu.aspx">Menu</a> </li>
                        <li class="nav-item"><a class="nav-link" href="About.aspx">About Us</a> </li>
                        <li class="nav-item"><a class="nav-link" href="Contact.aspx">Contact</a> </li>
                        <li class="nav-item"><a class="nav-link btn btn-primary text-white ml-2" href="Order.aspx"><i class="fas fa-shopping-cart"></i>Order Online </a></li>
                        <li class="nav-item"><a class="nav-link btn btn-primary text-white ml-2" href="Login.aspx"><i class="fa-solid fa-right-from-bracket"></i>Logout</a></li>

                    </ul>
                </div>
            </div>
        </nav>

       <!-- Hero Section -->
    <section class="hero-section" id="hero">
        <!-- Background Elements -->
        <div class="hero-background">
            <div class="pizza-bg pizza-1"></div>
            <div class="pizza-bg pizza-2"></div>
            <div class="pizza-bg pizza-3"></div>
            <div class="pizza-bg pizza-4"></div>
        </div>
        
        <!-- Particle Effect -->
        <div class="particles" id="particles"></div>
        
        <!-- Hero Content -->
        <div class="hero-content">
            <span class="hero-badge">Since 1985</span>
            <h1 class="hero-title">Authentic Italian Pizza Experience</h1>
            <p class="hero-subtitle">
                Handcrafted with passion using traditional recipes, fresh ingredients, and a whole lot of love. Taste the difference that 35 years of perfection makes.
            </p>
            
            <div class="hero-buttons">
                <a href="#" class="btn btn-primary">
                    <i class="fas fa-pizza-slice"></i> Order Now
                </a>
                <a href="#" class="btn btn-secondary">
                    <i class="fas fa-utensils"></i> View Menu
                </a>
            </div>
            
            <!-- Stats Section -->
            <div class="hero-stats">
                <div class="stat-item">
                    <span class="stat-number" data-target="35">5</span>
                    <span class="stat-label">Years Experience</span>
                </div>
                <div class="stat-item">
                    <span class="stat-number" data-target="50">4</span>
                    <span class="stat-label">Pizza Varieties</span>
                </div>
                <div class="stat-item">
                    <span class="stat-number" data-target="50000">100</span>
                    <span class="stat-label">Happy Customers</span>
                </div>
               
            </div>
        </div>
        
        <!-- Scroll Indicator -->
        <div class="scroll-indicator" id="scrollIndicator">
            <i class="fas fa-chevron-down"></i>
        </div>
    </section>

</asp:Content>

