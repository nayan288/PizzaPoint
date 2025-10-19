<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Registration.aspx.cs" Inherits="WebApplication1.Registration" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="utf-8" />
    <title>Pizza Point - Registration</title>
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        }

        body {
            background-color: #fff5e6;
            background-image: radial-gradient(#ff9f43 1.5px, transparent 1.5px);
            background-size: 30px 30px;
            display: flex;
            justify-content: center;
            align-items: center;
            min-height: 100vh;
            padding: 20px;
        }

        .container {
            background-color: white;
            border-radius: 15px;
            box-shadow: 0 10px 30px rgba(0, 0, 0, 0.15);
            width: 100%;
            max-width: 500px;
            padding: 30px;
            border-top: 5px solid #ff9f43;
        }

        h2 {
            color: #d35400;
            text-align: center;
            margin-bottom: 25px;
            font-size: 28px;
            position: relative;
        }

        h2:after {
            content: '';
            display: block;
            width: 80px;
            height: 3px;
            background: #ff9f43;
            margin: 10px auto;
            border-radius: 2px;
        }

        .pizza-icon {
            display: block;
            text-align: center;
            font-size: 40px;
            margin-bottom: 10px;
            color: #ff9f43;
        }

        .form-group {
            margin-bottom: 20px;
        }

        label {
            display: block;
            margin-bottom: 8px;
            color: #333;
            font-weight: 500;
        }

        input[type="text"],
        input[type="password"],
        textarea {
            width: 100%;
            padding: 12px 15px;
            border: 1px solid #ddd;
            border-radius: 8px;
            font-size: 16px;
            transition: all 0.3s;
        }

        input[type="text"]:focus,
        input[type="password"]:focus,
        textarea:focus {
            outline: none;
            border-color: #ff9f43;
            box-shadow: 0 0 0 3px rgba(255, 159, 67, 0.2);
        }

        textarea {
            min-height: 80px;
            resize: vertical;
        }

        .btn-submit {
            background-color: #ff9f43;
            color: white;
            border: none;
            padding: 14px 20px;
            width: 100%;
            border-radius: 8px;
            font-size: 18px;
            font-weight: 600;
            cursor: pointer;
            transition: background-color 0.3s;
            margin-top: 10px;
        }

        .btn-submit:hover {
            background-color: #e67e22;
        }

        .btn-submit:active {
            transform: translateY(1px);
        }

        .already-account {
            text-align: center;
            margin-top: 20px;
            color: #666;
        }

        .already-account a {
            color: #ff9f43;
            text-decoration: none;
            font-weight: 500;
        }

        .already-account a:hover {
            text-decoration: underline;
        }

        .form-footer {
            text-align: center;
            margin-top: 25px;
            color: #888;
            font-size: 14px;
        }

        @media (max-width: 600px) {
            .container {
                padding: 20px;
            }

            h2 {
                font-size: 24px;
            }
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="container">
            <div class="pizza-icon">🍕</div>
            <h2>Register at Pizza Point</h2>
            
            <div class="form-group">
                <label for="txtName">Name:</label>
                <asp:TextBox ID="txtName" runat="server" placeholder="Enter your name" />
            </div>

            <div class="form-group">
                <label for="txtEmail">Email:</label>
                <asp:TextBox ID="txtEmail" runat="server" placeholder="Enter your email" />
            </div>

            <div class="form-group">
                <label for="txtPhone">Phone Number:</label>
                <asp:TextBox ID="txtPhone" runat="server" placeholder="Enter your phone number" />
            </div>

            <div class="form-group">
                <label for="txtAddress">Address:</label>
                <asp:TextBox ID="txtAddress" runat="server" TextMode="MultiLine" placeholder="Enter your address" />
            </div>

            <div class="form-group">
                <label for="txtPassword">Password:</label>
                <asp:TextBox ID="txtPassword" runat="server" TextMode="Password" placeholder="Enter your password" />
            </div>

            <div class="form-group">
                <label for="txtConfirmPassword">Confirm Password:</label>
                <asp:TextBox ID="txtConfirmPassword" runat="server" TextMode="Password" placeholder="Confirm your password" />
            </div>

            <asp:Button ID="btnSubmit" runat="server" Text="Register" OnClick="btnSubmit_Click" />            
            <div class="already-account">
                Already have an account? <asp:Button ID="Button1" runat="server" Text="Login Now" OnClick="Button1_Click" />
            </div>
            
            <div class="form-footer">
                By registering, you agree to our Terms and Privacy Policy
            </div>
        </div>
    </form>
</body>
</html>
