<%@ Page Title="" Language="C#" MasterPageFile="~/Admin_Pizza.Master" AutoEventWireup="true" CodeBehind="Orders.aspx.cs" Inherits="WebApplication1.Orders" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    
    
</asp:Content>

<asp:Content ID="Content4" runat="server" ContentPlaceHolderID="ContentPlaceHolder1">
    <form id="form1" runat="server">
        <div class="container" style="display:flex;">
            <aside id="sidebar" style="width:220px;">
                <header>🍕 Pizza Point</header>
                <nav>
                    <a href="Dashboard.aspx"><span>🏠</span> Dashboard</a><br />
                    <a href="Orders.aspx"><span>📦</span> Orders</a><br />
                    <a href="Products.aspx"><span>🍕</span> Products</a><br />
                    <a href="Customers.aspx"><span>👥</span> Customers</a><br />
                    <a href="Settings.aspx"><span>⚙️</span> Settings</a><br />
                    <a href="Logout.aspx"><span>🚪</span> Logout</a><br />
                </nav>
            </aside>

            <div style="flex-grow:1; padding-left:20px;">
                <header style="display:flex; align-items:center; gap:10px;">
                    <button id="toggle-btn" type="button" aria-label="Toggle Sidebar">☰</button>
                    <div><strong>Admin Panel</strong></div>
                </header>

                <div style="margin-top:20px;">
                    <table>
                        <tr>
                            <td>Pizza Name:</td>
                            <td>
                                <asp:TextBox ID="txtname" runat="server"></asp:TextBox></td>
                            </tr>
                        <tr>
                            <td>Pizza Description:</td>
                            <td><asp:TextBox ID="txtdescription" runat="server" TextMode="MultiLine" Rows="4"></asp:TextBox></td>
                        </tr>
                        <tr>
                            <td>Category:</td>
                            <td>
                                <asp:DropDownList ID="drpcategory" runat="server" AutoPostBack="True">
                                    <asp:ListItem>--select--</asp:ListItem>
                                    <asp:ListItem>Veg</asp:ListItem>
                                    <asp:ListItem>Non-Veg</asp:ListItem>
                                    <asp:ListItem>Cheese</asp:ListItem>
                                </asp:DropDownList>
                            </td>
                        </tr>
                        <tr>
                            <td>Quantity:</td>
                            <td><asp:TextBox ID="txtquantity" runat="server"></asp:TextBox></td>
                        </tr>
                        <tr>
                            <td>MRP:</td>
                            <td><asp:TextBox ID="txtmrp" runat="server"></asp:TextBox></td>
                        </tr>
                        <tr>
                            <td>Discount:</td>
                            <td><asp:TextBox ID="txtdiscount" runat="server"></asp:TextBox></td>
                        </tr>
                        <tr>
                            <td>Pizza Image:</td>
                            <td><asp:FileUpload ID="FileUpload1" runat="server" /></td>
                        </tr>
                        <tr>
                            <td>Status:</td>
                            <td>
                                <asp:DropDownList ID="drpstatus" runat="server" AutoPostBack="True">
                                    <asp:ListItem>--select--</asp:ListItem>
                                    <asp:ListItem>Available</asp:ListItem>
                                    <asp:ListItem>Out Of Stock</asp:ListItem>
                                </asp:DropDownList>
                            </td>
                        </tr>
                        <tr>
                            <td>Topping(optional):</td>
                            <td>
                                <asp:DropDownList ID="drpOptinal" runat="server" AutoPostBack="True">
                                    <asp:ListItem>--select--</asp:ListItem>
                                    <asp:ListItem>Extra Cheese</asp:ListItem>
                                    <asp:ListItem>Mushroom</asp:ListItem>
                                    <asp:ListItem>Olives</asp:ListItem>
                                </asp:DropDownList>
                            </td>
                        </tr>
                    </table>

                    <asp:Button ID="Button1" runat="server" Text="Submit" OnClick="Button1_Click" />
                    &nbsp; <asp:Label ID="lblMsg" runat="server"></asp:Label>
                </div>
            </div>
        </div>
    </form>
    <style>
        <style>
    /* Global Styles */
    * {
        margin: 0;
        padding: 0;
        box-sizing: border-box;
        font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
    }

    body {
        background-color: #f5f5f5;
        color: #333;
    }

    /* Container Layout */
    .container {
        display: flex;
        min-height: 100vh;
    }

    /* Sidebar Styles */
    #sidebar {
        width: 220px;
        background: linear-gradient(135deg, #2c3e50, #34495e);
        color: white;
        padding: 0;
        box-shadow: 2px 0 5px rgba(0,0,0,0.1);
        transition: all 0.3s ease;
    }

    #sidebar header {
        background-color: #e74c3c;
        padding: 20px;
        font-size: 1.5em;
        font-weight: bold;
        text-align: center;
        border-bottom: 3px solid #c0392b;
    }

    #sidebar nav {
        padding: 20px 0;
    }

    #sidebar nav a {
        display: block;
        color: #ecf0f1;
        text-decoration: none;
        padding: 15px 25px;
        transition: all 0.3s ease;
        border-left: 4px solid transparent;
        font-size: 1em;
    }

    #sidebar nav a:hover {
        background-color: #34495e;
        border-left: 4px solid #e74c3c;
        color: white;
    }

    #sidebar nav a span {
        margin-right: 10px;
        font-size: 1.2em;
    }

    /* Main Content Area */
    .main-content {
        flex-grow: 1;
        padding: 20px;
        background-color: #f8f9fa;
    }

    /* Header Styles */
    header[style*="display:flex"] {
        background: white;
        padding: 15px 20px;
        border-radius: 8px;
        box-shadow: 0 2px 4px rgba(0,0,0,0.1);
        margin-bottom: 20px;
        border-left: 4px solid #e74c3c;
    }

    #toggle-btn {
        background: #e74c3c;
        color: white;
        border: none;
        padding: 10px 15px;
        border-radius: 5px;
        cursor: pointer;
        font-size: 1.2em;
        transition: background 0.3s ease;
    }

    #toggle-btn:hover {
        background: #c0392b;
    }

    /* Form Styles */
    table {
        width: 100%;
        max-width: 800px;
        background: white;
        border-radius: 8px;
        overflow: hidden;
        box-shadow: 0 2px 10px rgba(0,0,0,0.1);
        border-collapse: collapse;
    }

    table tr {
        border-bottom: 1px solid #e0e0e0;
    }

    table tr:last-child {
        border-bottom: none;
    }

    table td {
        padding: 15px 20px;
        vertical-align: top;
    }

    table td:first-child {
        font-weight: 600;
        color: #2c3e50;
        width: 200px;
        background-color: #f8f9fa;
    }

    /* Form Controls */
    input[type="text"], 
    textarea,
    select {
        width: 100%;
        padding: 10px 12px;
        border: 2px solid #e0e0e0;
        border-radius: 5px;
        font-size: 14px;
        transition: border 0.3s ease;
        background-color: white;
    }

    input[type="text"]:focus,
    textarea:focus,
    select:focus {
        outline: none;
        border-color: #e74c3c;
        box-shadow: 0 0 5px rgba(231, 76, 60, 0.3);
    }

    textarea {
        resize: vertical;
        min-height: 80px;
    }

    /* File Upload */
    input[type="file"] {
        padding: 8px;
        border: 2px dashed #e0e0e0;
        border-radius: 5px;
        background-color: #f8f9fa;
        width: 100%;
    }

    input[type="file"]:hover {
        border-color: #e74c3c;
    }

    /* Button Styles */
    #Button1 {
        background: linear-gradient(135deg, #e74c3c, #c0392b);
        color: white;
        border: none;
        padding: 12px 30px;
        border-radius: 5px;
        cursor: pointer;
        font-size: 1em;
        font-weight: 600;
        margin-top: 20px;
        transition: all 0.3s ease;
        box-shadow: 0 2px 5px rgba(0,0,0,0.2);
    }

    #Button1:hover {
        background: linear-gradient(135deg, #c0392b, #a93226);
        transform: translateY(-2px);
        box-shadow: 0 4px 8px rgba(0,0,0,0.3);
    }

    /* Label Message */
    #lblMsg {
        margin-left: 15px;
        padding: 8px 15px;
        border-radius: 4px;
        font-weight: 500;
    }

    /* Dropdown Styles */
    .dropdown {
        position: relative;
    }

    select {
        appearance: none;
        background-image: url("data:image/svg+xml;charset=UTF-8,%3csvg xmlns='http://www.w3.org/2000/svg' viewBox='0 0 24 24' fill='none' stroke='%23333' stroke-width='2' stroke-linecap='round' stroke-linejoin='round'%3e%3cpolyline points='6 9 12 15 18 9'%3e%3c/polyline%3e%3c/svg%3e");
        background-repeat: no-repeat;
        background-position: right 10px center;
        background-size: 16px;
        padding-right: 35px;
    }

    /* Responsive Design */
    @media (max-width: 768px) {
        .container {
            flex-direction: column;
        }
        
        #sidebar {
            width: 100%;
            height: auto;
        }
        
        #sidebar nav {
            display: flex;
            flex-wrap: wrap;
            justify-content: center;
        }
        
        #sidebar nav a {
            flex: 1;
            min-width: 120px;
            text-align: center;
        }
        
        table {
            font-size: 14px;
        }
        
        table td {
            padding: 10px;
        }
        
        table td:first-child {
            width: 150px;
        }
    }

    /* Animation for sidebar toggle */
    .sidebar-collapsed {
        width: 60px !important;
    }

    .sidebar-collapsed header,
    .sidebar-collapsed nav a span {
        display: none;
    }

    .sidebar-collapsed nav a {
        text-align: center;
        padding: 15px 5px;
        font-size: 0.8em;
    }

    /* Success/Error message colors */
    .success {
        color: #27ae60;
        background-color: #d5f4e6;
        border: 1px solid #27ae60;
    }

    .error {
        color: #e74c3c;
        background-color: #fadbd8;
        border: 1px solid #e74c3c;
    }
</style>
    </style>
</asp:Content>
