<%@ Page Title="" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="Menu.aspx.cs" Inherits="WebApplication1.Menu" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content4" ContentPlaceHolderID="ContentPlaceHolder3" runat="server">
</asp:Content>
<asp:Content ID="Content5" runat="server" contentplaceholderid="ContentPlaceHolder1">
                <!DOCTYPE html>
                <html>
                <head>
                    <meta charset="UTF-8">
                    <meta name="viewport" content="width=device-width, initial-scale=1.0"><title>Pizza Point - Delicious Pizzas</title>
                    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@4.6.0/dist/css/bootstrap.min.css">
                    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/5.15.3/css/all.min.css">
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

        .hero-content {
            text-align: center;
            margin-bottom: 50px;
        }

        .pizza-showcase {
            display: flex;
            justify-content: center;
            flex-wrap: wrap;
            gap: 30px;
            margin-top: 40px;
        }

        .pizza-item {
            text-align: center;
            max-width: 200px;
        }

        .pizza-image {
            width: 180px;
            height: 180px;
            border-radius: 50%;
            object-fit: cover;
            border: 5px solid var(--accent);
            box-shadow: 0 5px 15px rgba(0, 0, 0, 0.3);
            transition: transform 0.3s, box-shadow 0.3s;
        }

        .pizza-image:hover {
            transform: scale(1.05);
            box-shadow: 0 8px 20px rgba(0, 0, 0, 0.4);
        }

        .pizza-name {
            margin-top: 15px;
            font-weight: bold;
            font-size: 1.1rem;
            color: white;
        }

        .pizza-price {
            color: var(--accent);
            font-weight: bold;
        }

        .btn-primary {
            background-color: var(--primary);
            border-color: var(--primary);
            padding: 10px 25px;
            font-weight: bold;
            transition: all 0.3s;
        }

        .btn-primary:hover {
            background-color: #c0392b;
            border-color: #c0392b;
            transform: translateY(-2px);
        }

        @media (max-width: 768px) {
            .pizza-showcase {
                gap: 20px;
            }
            
            .pizza-item {
                max-width: 150px;
            }
            
            .pizza-image {
                width: 140px;
                height: 140px;
            }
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
                        }
                    </style>
                </head>
</asp:Content>
<asp:Content ID="Content6" runat="server" contentplaceholderid="ContentPlaceHolder2">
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
                                </ul>
                            </div>
                        </div>
        </nav>
        <!-- Hero Section -->
    <section class="hero-section">
        <div class="container">
            <div class="hero-content">
                <h1 class="display-4 mb-4">Authentic Italian Pizzas</h1>
                <p class="lead mb-4">Made with fresh ingredients and traditional recipes</p>
                <a href="Order.aspx" class="btn btn-primary btn-lg">Order Now <i class="fas fa-chevron-right ml-2"></i></a>
            </div>
            
            <div class="pizza-showcase">
                <!-- Margherita Classic -->
                <div class="pizza-item">
                    <img src="https://images.unsplash.com/photo-1574071318508-1cdbab80d002?ixlib=rb-1.2.1&auto=format&fit=crop&w=500&q=80" 
                         alt="Margherita Classic" class="pizza-image">
                    <div class="pizza-name">Margherita Classic</div>
                    <div class="pizza-price">$12.99</div>
                </div>
                
                <!-- Pepperoni Supreme -->
                <div class="pizza-item">
                    <img src="https://images.unsplash.com/photo-1595854341625-f33ee10dbf94?ixlib=rb-1.2.1&auto=format&fit=crop&w=500&q=80" 
                         alt="Pepperoni Supreme" class="pizza-image">
                    <div class="pizza-name">Pepperoni Supreme</div>
                    <div class="pizza-price">$14.99</div>
                </div>
                
                <!-- Garden Fresh -->
                <div class="pizza-item">
                    <img src="https://images.unsplash.com/photo-1604382355076-af4b0eb60143?ixlib=rb-1.2.1&auto=format&fit=crop&w=500&q=80" 
                         alt="Garden Fresh" class="pizza-image">
                    <div class="pizza-name">Garden Fresh</div>
                    <div class="pizza-price">$15.99</div>
                </div>

                
                <!-- Additional Pizzas -->
                <div class="pizza-item">
                    <img src="https://images.unsplash.com/photo-1571407970349-bc81e7e96d47?ixlib=rb-1.2.1&auto=format&fit=crop&w=500&q=80" 
                         alt="BBQ Chicken" class="pizza-image">
                    <div class="pizza-name">BBQ Chicken</div>
                    <div class="pizza-price">$16.99</div>
                </div>
                
            </div>
        </div>
    </section>

</asp:Content>

