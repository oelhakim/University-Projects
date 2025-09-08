<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="CustomerLogin.aspx.cs" Inherits="Milestone_3.WebForm4" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Customer Login - Telecom</title>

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

          .CustomerLogin-image {
    width: 30px; /* Adjust the width to make it smaller */
    height: auto; /* Maintain the aspect ratio */
    margin-bottom: 20px;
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
            width: 239px;
            height: 263px;
        }

    </style>
</head>
<body>

    <div class="login-container">
        <h1>Customer Login</h1>



        <!-- Customer Login Form -->
        <form id="form1" runat="server">
            <div id="customerLogin" class="section active">

                <fieldset>
                    <legend>Login</legend>
                    <img src="images/dashboard.png" alt="Telecommunication Icon" class="auto-style1" />

                    <!-- Mobile Number Input -->
                    <label for="MobileNumberTextBox">Mobile Number:</label>
                    <asp:TextBox ID="MobileNumberTextBox" runat="server" placeholder="Enter Mobile Number"></asp:TextBox>

                    <!-- Password Input -->
                    <label for="PasswordTextBox">Password:</label>
                    <asp:TextBox ID="PasswordTextBox" runat="server" TextMode="Password" placeholder="Enter Password"></asp:TextBox>

                    <!-- Login Button -->
                    <asp:Button ID="LoginButton" runat="server" Text="Login" OnClick="LoginButton_Click" CssClass="asp" />

                    <!-- Error Message Display -->
                    <asp:Label ID="LoginErrorLabel" runat="server" ForeColor="Red" CssClass="error-message" Visible="False"></asp:Label>
                </fieldset>
            </div>
        </form>
    </div>

</body>
</html>
