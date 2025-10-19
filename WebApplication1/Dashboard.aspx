<%@ Page Title="" Language="C#" MasterPageFile="~/Admin_Pizza.Master" AutoEventWireup="true" CodeBehind="Dashboard.aspx.cs" Inherits="WebApplication1.Dashboard" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
        <!DOCTYPE html>
    <html>
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Pizza Point - Admin</title>
        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
        <style>
            :root {
                --primary: #e74c3c;
                --secondary: #2c3e50;
                --accent: #f39c12;
                --light: #ecf0f1;
                --dark: #2c3e50;
                --success: #27ae60;
                --warning: #f39c12;
                --danger: #c0392b;
                --gray: #95a5a6;
                --sidebar-width: 250px;
                --header-height: 70px;
            }

            * {
                margin: 0;
                padding: 0;
                box-sizing: border-box;
                font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            }

            body {
                background-color: #f5f7fa;
                color: var(--dark);
                overflow-x: hidden;
                min-height: 100vh;
                display: flex;
                flex-direction: column;
            }

            /* Layout */
            .admin-container {
                display: flex;
                flex: 1;
            }

            /* Sidebar */
            .sidebar {
                width: var(--sidebar-width);
                background: var(--secondary);
                color: white;
                height: 100vh;
                position: fixed;
                transition: all 0.3s ease;
                z-index: 1000;
            }

            .sidebar-header {
                padding: 20px;
                background: rgba(0, 0, 0, 0.2);
                border-bottom: 1px solid rgba(255, 255, 255, 0.1);
            }

            .sidebar-header h2 {
                display: flex;
                align-items: center;
                gap: 10px;
                color: white;
                font-size: 1.5rem;
            }

            .sidebar-header h2 i {
                color: var(--primary);
            }

            .sidebar-menu {
                padding: 20px 0;
            }

            .menu-category {
                padding: 10px 20px;
                font-size: 0.8rem;
                text-transform: uppercase;
                color: var(--gray);
                letter-spacing: 1px;
            }

            .menu-item {
                padding: 12px 20px;
                display: flex;
                align-items: center;
                gap: 15px;
                color: #ddd;
                text-decoration: none;
                transition: all 0.3s;
                border-left: 4px solid transparent;
            }

            .menu-item:hover, .menu-item.active {
                background: rgba(0, 0, 0, 0.2);
                color: white;
                border-left: 4px solid var(--primary);
            }

            .menu-item i {
                width: 20px;
                text-align: center;
            }

            /* Main Content */
            .main-content {
                flex: 1;
                margin-left: var(--sidebar-width);
                display: flex;
                flex-direction: column;
                min-height: 100vh;
                justify-content: space-between; /* Added this to push footer to the bottom */
            }

            /* Header */
            .header {
                background: white;
                height: var(--header-height);
                display: flex;
                justify-content: space-between;
                align-items: center;
                padding: 0 30px;
                box-shadow: 0 2px 10px rgba(0, 0, 0, 0.1);
                position: sticky;
                top: 0;
                z-index: 100;
            }

            .header-left {
                display: flex;
                align-items: center;
            }

            .toggle-sidebar {
                background: none;
                border: none;
                font-size: 1.5rem;
                cursor: pointer;
                color: var(--dark);
                margin-right: 20px;
            }

            .search-box {
                display: flex;
                align-items: center;
                background: var(--light);
                padding: 8px 15px;
                border-radius: 20px;
            }

            .search-box input {
                border: none;
                background: transparent;
                outline: none;
                margin-left: 10px;
                width: 200px;
            }

            .header-right {
                display: flex;
                align-items: center;
                gap: 20px;
            }

            .notification {
                position: relative;
                cursor: pointer;
            }

            .notification-badge {
                position: absolute;
                top: -5px;
                right: -5px;
                background: var(--primary);
                color: white;
                font-size: 0.7rem;
                width: 18px;
                height: 18px;
                border-radius: 50%;
                display: flex;
                justify-content: center;
                align-items: center;
            }

            .user-profile {
                display: flex;
                align-items: center;
                gap: 10px;
                cursor: pointer;
            }

            .user-avatar {
                width: 40px;
                height: 40px;
                border-radius: 50%;
                background: var(--secondary);
                display: flex;
                align-items: center;
                justify-content: center;
                color: white;
                font-weight: bold;
            }

            /* Content Area */
            .content {
                flex: 1; /* This makes the content grow to fill the available space */
                padding: 30px;
                display: flex;
                align-items: center;
                justify-content: center;
            }

            .content-placeholder {
                text-align: center;
                color: var(--gray);
            }

            .content-placeholder i {
                font-size: 5rem;
                margin-bottom: 20px;
                color: #ddd;
            }

            .content-placeholder p {
                font-size: 1.2rem;
            }

            /* Footer */
            .footer {
                background: var(--secondary);
                color: white;
                padding: 20px 30px;
                display: flex;
                justify-content: space-between;
                align-items: center;
            }

            .footer-links {
                display: flex;
                gap: 20px;
            }

            .footer-links a {
                color: #ddd;
                text-decoration: none;
                transition: color 0.3s;
            }

            .footer-links a:hover {
                color: white;
            }

            .copyright {
                color: #aaa;
                font-size: 0.9rem;
            }

            /* Responsive */
            @media (max-width: 992px) {
                .sidebar {
                    transform: translateX(-100%);
                }

                .sidebar.active {
                    transform: translateX(0);
                }

                .main-content {
                    margin-left: 0;
                }

                .search-box input {
                    width: 150px;
                }
            }

            @media (max-width: 576px) {
                .header {
                    padding: 0 15px;
                }

                .search-box {
                    display: none;
                }

                .footer {
                    flex-direction: column;
                    gap: 15px;
                    text-align: center;
                }

                .footer-links {
                    flex-wrap: wrap;
                    justify-content: center;
                }
            }
        </style>
    </head>

</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
     <body>
     <div class="admin-container">
         <!-- Sidebar -->
         <aside class="sidebar">
             <div class="sidebar-header">
                 <h2><i class="fas fa-pizza-slice"></i>Pizza Point</h2>
             </div>
             <nav class="sidebar-menu">
                 <div class="menu-category">
                     Main
                 </div>
                 <a href="Dashboard.aspx" class="menu-item active"><i class="fas fa-home"></i><span>Dashboard</span></a>
                 <a href="Orders.aspx" class="menu-item"><i class="fas fa-shopping-cart"></i><span>Orders</span></a>
                 <a href="Menu Items" class="menu-item"><i class="fas fa-pizza-slice"></i><span>Menu Items</span></a>
                 <a href="#" class="menu-item"><i class="fas fa-users"></i><span>Customers</span></a>
                 <div class="menu-category">Management</div>
                 <a href="#" class="menu-item"><i class="fas fa-chart-line"></i><span>Reports</span></a>
                 <a href="#" class="menu-item"><i class="fas fa-box"></i><span>Inventory</span></a>
                 <a href="#" class="menu-item"><i class="fas fa-user-cog"></i><span>Staff</span></a>
                 <div class="menu-category">Settings</div>
                 <a href="#" class="menu-item"><i class="fas fa-cog"></i><span>Settings</span></a>
                 <a href="#" class="menu-item"><i class="fas fa-question-circle"></i><span>Help & Support</span></a>
             </nav>
         </aside>

         <!-- Main Content -->
         <div class="main-content">
             <!-- Header -->
             <header class="header">
                 <div class="header-left">
                     <button class="toggle-sidebar">
                         <i class="fas fa-bars"></i>
                     </button>
                     <div class="search-box">
                         <i class="fas fa-search"></i>
                         <input type="text" placeholder="Search...">
                     </div>
                 </div>
                 <div class="header-right">
                     <div class="notification">
                         <i class="fas fa-bell"></i><span class="notification-badge">3</span>
                     </div>
                     <div class="user-profile">
                         <div class="user-avatar">
                             AM
                         </div>
                         <div class="user-info">
                             <div class="user-name">Admin Manager</div>
                             <div class="user-role">Administrator</div>
                         </div>
                     </div>
                 </div>
             </header>

             <!-- Content Area -->
             <div class="content">
                 <div class="content-placeholder">
                     <i class="fas fa-pizza-slice"></i>
                     <p>Main content area - Dashboard components would appear here</p>
                 </div>
             </div>

             <!-- Footer -->
             <footer class="footer">
                 <div class="footer-links">
                     <a href="#">Privacy Policy</a>
                     <a href="#">Terms of Service</a>
                     <a href="#">Contact Support</a>
                 </div>
                 <div class="copyright">
                     &copy; 2023 Pizza Point Admin. All rights reserved.
                 </div>
             </footer>
         </div>
     </div>

     <script>
         document.querySelector('.toggle-sidebar').addEventListener('click', function () {
             document.querySelector('.sidebar').classList.toggle('active');
         });
     </script>
 </body>
</asp:Content>

