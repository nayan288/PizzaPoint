<!-- Login.aspx -->
<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Login.aspx.cs" Inherits="WebApplication1.Login" %>
<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Login</title>
    <style>
        body {
            margin: 0;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background-color: #FEEBC8;
            background-image: url('images/dots.png');
            background-size: contain;
            background-repeat: repeat;
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
        }
        .login-container {
            background: #fff;
            border-radius: 20px;
            padding: 40px 50px;
            box-shadow: 0 0 30px rgba(255, 165, 0, 0.2);
            width: 320px;
            text-align: center;
        }
        .login-container h2 {
            color: #d46f00;
            margin-bottom: 15px;
            font-weight: 700;
        }
        .login-container h2::before {
            content: "🍕";
            display: block;
            font-size: 40px;
            margin-bottom: 10px;
        }
        label {
            font-weight: 600;
            display: block;
            text-align: left;
            margin-bottom: 5px;
            color: #d46f00;
        }
        input[type="text"], input[type="password"] {
            width: 100%;
            padding: 12px 15px;
            margin-bottom: 20px;
            border: 1px solid #ccc;
            border-radius: 10px;
            font-size: 14px;
            box-sizing: border-box;
            outline: none;
            transition: border-color 0.3s ease;
        }
        input[type="text"]:focus, input[type="password"]:focus {
            border-color: #d46f00;
        }
        .btn-login {
            background-color: #d46f00;
            border: none;
            color: white;
            padding: 12px 20px;
            font-size: 16px;
            border-radius: 20px;
            cursor: pointer;
            width: 100%;
            transition: background-color 0.3s ease;
        }
        .btn-login:hover {
            background-color: #b05c00;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="login-container">
            <h2>Login at Pizza Point</h2>
            <asp:Label runat="server" AssociatedControlID="txtEmail" Text="Email:" />
            <asp:TextBox ID="txtEmail" runat="server" CssClass="input-text" />
            <asp:Label runat="server" AssociatedControlID="txtPassword" Text="Password:" />
            <asp:TextBox ID="txtPassword" runat="server" TextMode="Password" CssClass="input-text" />
            <asp:Button ID="Button1" runat="server" Text="Login" CssClass="btn-login" OnClick="Button1_Click" />
        </div>
    </form>
</body>
</html>
