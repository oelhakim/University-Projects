<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="AdminLogin.aspx.cs" Inherits="Milestone_3.WebForm1" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Admin Login - Telecom</title>

    <!-- Link to Google Fonts (Poppins) -->
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500&display=swap" rel="stylesheet">

    <style>
        /* Global Styles */
        body {
            font-family: 'Poppins', sans-serif; /* Clean modern font */
            background-color: #f4f7fc; /* Light background color */
            margin: 0;
            padding: 0;
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh; /* Full height */
            text-align: center;
        }

        /* Container for the login form */
        .login-container {
            background-color: white;
            padding: 30px;
            border-radius: 10px;
            box-shadow: 0px 8px 24px rgba(0, 0, 0, 0.1);
            width: 100%;
            max-width: 400px; /* Max width for the form */
        }

        h1 {
            font-size: 2.5rem;
            color: #004080;
            margin-bottom: 30px;
        }
         .AdminLogin-image {
            width: 70px; /* Smaller size */
            height: auto; /* Maintain aspect ratio */
            margin-bottom: 10px;
        }

        fieldset {
            border: 1px solid #ddd;
            padding: 20px;
            border-radius: 8px;
            background-color: #fafafa;
        }

        legend {
            font-size: 1.3rem;
            font-weight: bold;
            color: #004080;
        }

        label {
            font-size: 1.1rem;
            color: #333;
            margin-bottom: 8px;
            text-align: left;
            display: block;
        }

        /* Input Field Styles */
        input[type="text"], input[type="password"] {
            width: 100%;
            padding: 12px;
            font-size: 1rem;
            border-radius: 6px;
            border: 1px solid #ccc;
            margin-bottom: 20px;
            box-sizing: border-box;
        }

        input[type="text"]:focus, input[type="password"]:focus {
            border-color: #004080;
            outline: none;
        }

        /* Button Styles */
        .asp:Button {
            background-color: #004080;
            color: white;
            padding: 12px 24px;
            font-size: 1.1rem;
            border: none;
            border-radius: 6px;
            cursor: pointer;
            transition: background-color 0.3s ease, transform 0.3s ease;
            width: 100%; /* Full width button */
        }

        .asp:Button:hover {
            background-color: #005ba1;
            transform: translateY(-2px);
        }

        .asp:Button:active {
            transform: translateY(0);
        }

        /* Error message styling */
        .error-message {
            color: red;
            font-size: 1rem;
            margin-top: 10px;
        }

        /* Responsive Design */
        @media (max-width: 768px) {
            h1 {
                font-size: 2rem;
            }
            .login-container {
                width: 100%;
                padding: 20px;
            }
        }

        .auto-style1 {
            width: 311px;
            height: 251px;
            margin-left: 0px;
        }

    </style>
</head>
<body>

    <div class="login-container">
        <h1>Admin Login</h1>

        <!-- Admin Login Form -->
        <form id="form1" runat="server">
            <img src="images/personal-security.png" alt="Telecommunication Icon" class="auto-style1" />

            <div id="adminLogin" class="section active">
                <fieldset>
                    <legend>Admin Login</legend>
                    <!-- Admin ID Input -->
                    <label for="AdminIDTextBox">Admin ID:</label>
                    <asp:TextBox ID="AdminIDTextBox" runat="server" placeholder="Enter Admin ID"></asp:TextBox>

                    <!-- Password Input -->
                    <label for="PasswordTextBox">Password:</label>
                    <asp:TextBox ID="PasswordTextBox" runat="server" TextMode="Password" placeholder="Enter Password"></asp:TextBox>

                    <!-- Login Button -->
                    <asp:Button ID="AdminLoginButton" runat="server" Text="Login" OnClick="AdminLoginButton_Click" CssClass="asp" />

                    <!-- Error Message Display -->
                    <asp:Label ID="AdminLoginStatusLabel" runat="server" ForeColor="Red" CssClass="error-message"></asp:Label>
                </fieldset>
            </div>
        </form>
    </div>

</body>
</html>
