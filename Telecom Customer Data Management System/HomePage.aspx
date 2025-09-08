<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="HomePage.aspx.cs" Inherits="Team_110_Milestone_3.WebForm1" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Admin and Customer Panel</title>

    <!-- Link to Google Fonts (Poppins) -->
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600&display=swap" rel="stylesheet">

    <style>
        /* Global Styles */
        body {
            font-family: 'Poppins', sans-serif;
            margin: 0;
            padding: 0;
            background: linear-gradient(135deg, #FFEFBA, #FFFFFF); /* Warm gradient */
            display: flex;
            flex-direction: column;
            justify-content: space-between;
            align-items: center;
            text-align: center;
            min-height: 100vh;
        }

        h1 {
            font-size: 3.5rem;
            color: #1B475D; /* Rhino */
            margin-bottom: 20px;
            animation: fadeIn 1.5s ease-in-out;
        }
         .homepage-image {
            width: 100px; /* Smaller size */
            height: auto; /* Maintain aspect ratio */
            margin-bottom: 20px;
        }

        p {
            font-size: 1.2rem;
            color: #4D4D4D;
            margin-bottom: 50px;
            animation: fadeIn 2s ease-in-out;
        }

        /* Navigation Menu */
       .nav-menu .asp {
        padding: 15px 35px;
        font-size: 1.2rem;
        font-weight: 600;
        border: none;
        border-radius: 50px;
        cursor: pointer;
        color: white;
        background: linear-gradient(135deg, #1B475D, #8EBD9D); /* Gradient for buttons */
        box-shadow: 0px 8px 15px rgba(0, 0, 0, 0.1);
        transition: transform 0.3s ease, box-shadow 0.3s ease, background 0.3s ease;
    }

    .nav-menu .asp:hover {
        background: linear-gradient(135deg, #8EBD9D, #1B475D); /* Reverse gradient */
        transform: translateY(-8px);
        box-shadow: 0px 12px 20px rgba(0, 0, 0, 0.2);
    }

    .nav-menu .asp:active {
        transform: translateY(2px);
        box-shadow: 0px 4px 6px rgba(0, 0, 0, 0.1);
    }
        /* Animated Heading Glow */
        h1::after {
            content: '';
            display: block;
            width: 80px;
            height: 5px;
            margin: 10px auto 0;
            background: #1B475D;
            border-radius: 10px;
            animation: grow 1.5s infinite alternate;
        }

        /* Footer Styles */
        footer {
            width: 100%;
            background-color: #1B475D;
            color: white;
            font-size: 0.9rem;
            padding: 10px 20px;
            text-align: center;
        }

        footer a {
            color: #B4BD62; /* Light Olive */
            text-decoration: none;
            margin: 0 10px;
        }

        footer a:hover {
            text-decoration: underline;
        }

        /* Keyframes for Animations */
        @keyframes fadeIn {
            from {
                opacity: 0;
                transform: translateY(-20px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }

        @keyframes grow {
            from {
                width: 60px;
            }
            to {
                width: 100px;
            }
        }

        /* Responsive Design */
        @media (max-width: 768px) {
            h1 {
                font-size: 2.8rem;
            }
           
            .nav-menu {
                flex-direction: column;
                gap: 20px;
            }
            .nav-menu button {
                width: 80%;
                padding: 15px;
            }
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <h1>WELCOME TO YOUR TELECOM EXPERIENCE!</h1>
       
       
        <p>Stay connected. Stay informed. Choose your path below to explore the best of our services.</p>
        <!-- Updated image source -->
        <img src="images/networking.png" alt="Telecommunication Icon" class="homepage-image" />
        <img src="images/mobile.png" alt="Telecommunication Icon" class="homepage-image" />
        <img src="images/wifi-signal.png" alt="Telecommunication Icon" class="homepage-image" />


        <div class="nav-menu">
            <asp:Button ID="AdminLoginButton" runat="server" Text="Admin Login" OnClick="RedirectToAdminLogin" CssClass="asp" Height="73px" Width="276px" />
            <asp:Button ID="CustomerLoginButton" runat="server" Text="Customer Login" OnClick="RedirectToCustomerLogin" CssClass="asp" Height="72px" Width="312px" />
        </div>
    </form>

    <footer>
        © 2024 Telecom Company. All rights reserved. 
        <a href="#">Privacy Policy</a> | 
        <a href="#">Terms of Service</a>
    </footer>
</body>
</html>
