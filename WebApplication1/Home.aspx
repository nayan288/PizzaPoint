<%@ Page Title="" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="Home.aspx.cs" Inherits="WebApplication1.Home" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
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
                        <li class="nav-item active"><a class="nav-link" href="Default.aspx">Home</a> </li>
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
        <section class="hero-section text-center">
            <div class="container">
                <h1 class="display-4 mb-4">Authentic Italian Pizzas</h1>
                <p class="lead mb-4">
                    Made with fresh ingredients and traditional recipes
                </p>
                <a href="Order.aspx" class="btn btn-primary btn-lg">Order Now <i class="fas fa-chevron-right ml-2"></i></a>
            </div>
        </section>

        <!-- Featured Pizzas -->
        <section class="container mb-5">
            <h2 class="section-title">Our Specialties</h2>
            <div class="row">
                <!-- Pizza 1 -->
                <div class="col-md-4 mb-4">
                    <div class="card pizza-card">
                        <div class="position-relative">
                            <img src="https://images.unsplash.com/photo-1574071318508-1cdbab80d002?ixlib=rb-1.2.1&auto=format&fit=crop&w=1350&q=80" class="card-img-top" alt="Margherita Pizza">
                            <div class="price-tag">
                                $12.99
                            </div>
                        </div>
                        <div class="card-body">
                            <h5 class="card-title">Margherita Classic</h5>
                            <p class="card-text">
                                Fresh tomatoes, mozzarella, basil, and extra virgin olive oil on our classic crust.
                            </p>
                            <div class="text-center">
                                <a href="Order.aspx?pizza=1" class="btn btn-primary">Add to Order</a>
                            </div>
                        </div>
                    </div>
                </div>

                <!-- Pizza 2 -->
                <div class="col-md-4 mb-4">
                    <div class="card pizza-card">
                        <div class="position-relative">
                            <img src="https://images.unsplash.com/photo-1595854341625-f33ee10dbf94?ixlib=rb-1.2.1&auto=format&fit=crop&w=1350&q=80" class="card-img-top" alt="Pepperoni Pizza">
                            <div class="price-tag">
                                $14.99
                            </div>
                        </div>
                        <div class="card-body">
                            <h5 class="card-title">Pepperoni Supreme</h5>
                            <p class="card-text">
                                Double pepperoni, mozzarella blend, and our signature tomato sauce.
                            </p>
                            <div class="text-center">
                                <a href="Order.aspx?pizza=2" class="btn btn-primary">Add to Order</a>
                            </div>
                        </div>
                    </div>
                </div>

                <!-- Pizza 3 -->
                <div class="col-md-4 mb-4">
                    <div class="card pizza-card">
                        <div class="position-relative">
                            <img src="https://images.unsplash.com/photo-1604382355076-af4b0eb60143?ixlib=rb-1.2.1&auto=format&fit=crop&w=1350&q=80" class="card-img-top" alt="Veggie Pizza">
                            <div class="price-tag">
                                $15.99
                            </div>
                        </div>
                        <div class="card-body">
                            <h5 class="card-title">Garden Fresh</h5>
                            <p class="card-text">
                                Bell peppers, mushrooms, olives, onions, and tomatoes on a thin crust.
                            </p>
                            <div class="text-center">
                                <a href="Order.aspx?pizza=3" class="btn btn-primary">Add to Order</a>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
            <div class="text-center mt-4">
                <a href="Menu.aspx" class="btn btn-outline-primary btn-lg">View Full Menu</a>
            </div>
        </section>

        <!-- About Section -->
        <section class="about-section">
            <div class="container">
                <div class="row align-items-center">
                    <div class="col-md-6">
                        <h2 class="section-title text-left">Our Story</h2>
                        <p class="lead">
                            Serving the community since 1985
                        </p>
                        <p>
                            Pizza Point was founded with a simple mission: to create authentic Italian pizzas using traditional methods and the freshest ingredients. Our recipes have been passed down through generations, ensuring an authentic taste experience in every bite.
                        </p>
                        <p>
                            We take pride in our hand-tossed crusts, homemade sauces, and premium toppings. Each pizza is crafted with care and baked to perfection in our stone-fired ovens.
                        </p>
                        <a href="About.aspx" class="btn btn-primary">Learn More</a>
                    </div>
                    <div class="col-md-6">
                        <img src="https://images.unsplash.com/photo-1590959651373-a3db0f38a961?ixlib=rb-1.2.1&auto=format&fit=crop&w=1350&q=80" alt="Pizza Chef" class="img-fluid rounded shadow">
                    </div>
                </div>
            </div>
        </section>

        <!-- Testimonials -->
        <section class="container my-5">
            <h2 class="section-title">What Our Customers Say</h2>
            <div class="row">
                <div class="col-md-4 mb-4">
                    <div class="testimonial-card">
                        <p class="testimonial-text">
                            "The best pizza in town! The crust is perfectly crispy and the ingredients are always fresh."
                        </p>
                        <p class="testimonial-author">
                            - Maria L.
                        </p>
                    </div>
                </div>
                <div class="col-md-4 mb-4">
                    <div class="testimonial-card">
                        <p class="testimonial-text">
                            "I've been coming to Pizza Point for over 10 years. Their consistency and quality are unmatched."
                        </p>
                        <p class="testimonial-author">
                            - James T.
                        </p>
                    </div>
                </div>
                <div class="col-md-4 mb-4">
                    <div class="testimonial-card">
                        <p class="testimonial-text">
                            "Their delivery service is fast and the pizza always arrives hot and delicious. Highly recommend!"
                        </p>
                        <p class="testimonial-author">
                            - Sarah K.
                        </p>
                    </div>
                </div>
            </div>
        </section>
</asp:Content>
<asp:Content ID="Content7" runat="server" ContentPlaceHolderID="ContentPlaceHolder3">
    <!-- Footer -->
    <footer>
        <div class="container">
            <div class="row">
                <div class="col-md-4 mb-4">
                    <h4 class="footer-title">Pizza Point</h4>
                    <p>
                        Serving delicious, authentic Italian pizzas since 1985.
                    </p>
                    <div class="social-icons">
                        <a href="#"><i class="fab fa-facebook"></i></a><a href="#"><i class="fab fa-instagram"></i></a><a href="#"><i class="fab fa-twitter"></i></a>
                    </div>
                </div>
                <div class="col-md-4 mb-4">
                    <h4 class="footer-title">Hours</h4>
                    <ul class="opening-hours">
                        <li>Monday - Thursday: 11am - 10pm</li>
                        <li>Friday - Saturday: 11am - 11pm</li>
                        <li>Sunday: 12pm - 9pm</li>
                    </ul>
                </div>
                <div class="col-md-4">
                    <h4 class="footer-title">Contact Us</h4>
                    <p>
                        <i class="fas fa-map-marker-alt mr-2"></i>123 Main Street, City, State
                    </p>
                    <p>
                        <i class="fas fa-phone mr-2"></i>(555) 123-4567
                    </p>
                    <p>
                        <i class="fas fa-envelope mr-2"></i>info@pizzapoint.com
                    </p>
                </div>
            </div>
            <hr class="bg-light">
            <div class="text-center pt-3">
                <p>
                    &copy; 2023 Pizza Point. All rights reserved.
                </p>
            </div>
        </div>
    </footer>

    <script src="https://code.jquery.com/jquery-3.5.1.slim.min.js"></script>
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@4.6.0/dist/js/bootstrap.bundle.min.js"></script>
    </body>
</html>

</asp:Content>

