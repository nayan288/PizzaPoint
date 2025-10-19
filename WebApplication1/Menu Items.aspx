<%@ Page Title="" Language="C#" MasterPageFile="~/Admin.Master" AutoEventWireup="true" CodeBehind="Menu Items.aspx.cs" Inherits="WebApplication1.Menu_Items" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
     <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/7.0.1/css/all.min.css" integrity="sha512-2SwdPD6INVrV/lHTZbO2nodKhrnDdJK9/kg2XD1r9uGqPo1cUbujc+IYdlYdEErWNu69gVcYgdxlmVmzTWnetw==" crossorigin="anonymous" referrerpolicy="no-referrer" />
      
</asp:Content>
<asp:Content ID="Content5" runat="server" contentplaceholderid="ContentPlaceHolder2">
    <body>
        <div class="admin-container">
        <!-- Sidebar -->
            <aside class="sidebar">
                <div class="sidebar-header">
                    <h2><i class="fas fa-pizza-slice"></i>Pizza Point</h2>
                </div>
                <nav class="sidebar-menu">
                    <div class="menu-category">
                        Main</div>
                    <a href="Dashboard.aspx" class="menu-item active"><i class="fas fa-home"></i><span>Dashboard</span> </a><a href="Orders.aspx" class="menu-item"><i class="fas fa-shopping-cart"></i><span>Orders</span> </a><a href="#" class="menu-item"><i class="fas fa-pizza-slice"></i><span>Menu Items</span> </a><a href="#" class="menu-item"><i class="fas fa-users"></i><span>Customers</span> </a>
                    <div class="menu-category">
                        Management</div>
                    <a href="#" class="menu-item"><i class="fas fa-chart-line"></i><span>Reports</span> </a><a href="#" class="menu-item"><i class="fas fa-box"></i><span>Inventory</span> </a><a href="#" class="menu-item"><i class="fas fa-user-cog"></i><span>Staff</span> </a>
                    <div class="menu-category">
                        Settings</div>
                    <a href="#" class="menu-item"><i class="fas fa-cog"></i><span>Settings</span> </a><a href="#" class="menu-item"><i class="fas fa-question-circle"></i><span>Help & Support</span> </a>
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
                                AM</div>
                            <div class="user-info">
                                <div class="user-name">
                                    Admin Manager</div>
                                <div class="user-role">
                                    Administrator</div>
                            </div>
                        </div>
                    </div>
                </header>

            <!-- Content Area -->
                <div class="content">
                    <div class="content-placeholder">
                        <i class="fas fa-pizza-slice"></i>
                        <p>
                            Main content area - Dashboard components would appear here</p>
                    </div>
                </div>
        </div>
</asp:Content>
<asp:Content ID="Content6" runat="server" contentplaceholderid="ContentPlaceHolder3">
                  <!-- Footer -->
            <footer class="footer">
                <div class="footer-links">
                    <a href="#">Privacy Policy</a> <a href="#">Terms of Service</a> <a href="#">Contact Support</a>
                </div>
                <div class="copyright">
                    &copy; 2023 Pizza Point Admin. All rights reserved.
                </div>
    </footer>
        </div>
    </div>

    <script>
        // Toggle sidebar on mobile
        document.querySelector('.toggle-sidebar').addEventListener('click', function() {
            document.querySelector('.sidebar').classList.toggle('active');
        });
    </script>
</body>
            </asp:Content>

