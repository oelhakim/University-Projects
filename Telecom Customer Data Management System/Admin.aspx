<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Admin.aspx.cs" Inherits="Milestone_3.WebForm2" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Admin Dashboard - Telecom Company</title>
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600&display=swap" rel="stylesheet">
    <!-- Adding Google Font (Poppins) -->

    <style>
        /* Global Styles */
        body {
            font-family: 'Trebuchet MS', sans-serif; /* Using Poppins font for a modern look */
            background-color: #f4f4f9;
            margin: 0;
            padding: 0;
            color: #333;
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh; /* Full view height */
        }

        /* Container for the whole form */
        form {
            display: flex;
            flex-direction: column;
            align-items: center;
            width: 100%;
            max-width: 1300px; /* Adjust maximum width */
            padding: 20px;
            box-sizing: border-box;
            height: 100%; /* Full height */
            overflow-y: auto;
        }

        /* Section Container */
        .section {
            width: 100%;
            margin: 20px 0;
            padding: 20px;
            background-color: white;
            border-radius: 8px;
            box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);
        }

        h2 {
            text-align: center;
            font-size: 2.5rem;
            color: #004080;
            margin-bottom: 30px;
        }

        /* Fieldset Style */
        fieldset {
            border: 2px solid #004080;
            padding: 15px;
            margin: 10px 0;
            border-radius: 8px;
        }

        legend {
            font-weight: bold;
            color: #004080;
            font-size: 1.5rem;
        }

        /* Grid layout for content */
        .grid-container {
            margin-top: 20px;
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(300px, 1fr));
            gap: 20px;
        }

        /* Button Styles */
        .asp:Button {
            background-color: #004080;
            color: white;
            padding: 10px 20px;
            font-size: 1.1rem;
            border: none;
            border-radius: 4px;
            cursor: pointer;
            transition: background-color 0.3s ease;
        }

        .asp:Button:hover {
            background-color: #005ba1;
        }

        /* Input Text Box */
        input[type="text"], input[type="date"], input[type="password"], input[type="number"] {
            width: 100%;
            padding: 10px;
            border-radius: 4px;
            border: 1px solid #ccc;
            margin-bottom: 10px;
            font-size: 1.1rem;
        }

        /* Label Styling */
        label {
            display: block;
            font-size: 1.1rem;
            color: #004080;
            margin-bottom: 5px;
        }

        /* Grid View Styling */
        .asp:GridView {
            width: 100%;
            margin-top: 15px;
            border-collapse: collapse;
        }

        .asp:GridView th, .asp:GridView td {
            padding: 10px;
            border: 1px solid #ddd;
            text-align: left;
        }

        .asp:GridView th {
            background-color: #004080;
            color: white;
        }

        .asp:GridView tr:nth-child(even) {
            background-color: #f2f2f2;
        }

        .asp:GridView tr:hover {
            background-color: #d1e0f5;
        }

        /* Responsive Styling */
        @media (max-width: 768px) {
            .grid-container {
                grid-template-columns: 1fr;
            }
        }

        /* Button container for the Admin Actions */
        .admin-actions-container {
            display: flex;
            flex-direction: column;
            align-items: center;
            gap: 20px;
            margin-top: 20px;
            width: 100%;
        }

        /* Style for the entire page to ensure full-page fit */
        html, body {
            height: 100%;
            display: flex;
            justify-content: center;
            align-items: center;
            margin: 0;
            padding: 0;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div>
            <!-- Admin Functionalities Section -->
            <div id="adminSection" class="section">
                <h2>ADMIN FUNCTIONALITIES</h2>
                <div class="admin-actions-container">
                    <!-- Customer Profiles and Active Accounts -->
                    <fieldset>
                        <legend>Customer Profiles and Active Accounts</legend>
                        <asp:Button ID="ViewCustomerProfilesButton" runat="server" Text="View Customer Profiles" OnClick="ViewCustomerProfiles_Click" CssClass="asp" />
                        <div class="grid-container">
                            <asp:GridView ID="CustomerProfilesGrid" runat="server" AutoGenerateColumns="True"></asp:GridView>
                        </div>
                    </fieldset>

                    <!-- Physical Stores and Redeemed Vouchers -->
                    <fieldset>
                        <legend>Physical Stores and Redeemed Vouchers</legend>
                        <asp:Button ID="ViewStoresAndVouchersButton" runat="server" Text="View Stores and Vouchers" OnClick="ViewStoresAndVouchers_Click" CssClass="asp" />
                        <div class="grid-container">
                            <asp:GridView ID="StoresGrid" runat="server" AutoGenerateColumns="True"></asp:GridView>
                        </div>
                    </fieldset>

                    <!-- Resolved Tickets -->
                    <fieldset>
                        <legend>Resolved Tickets</legend>
                        <asp:Button ID="ViewResolvedTicketsButton" runat="server" Text="View Resolved Tickets" OnClick="ViewResolvedTickets_Click" CssClass="asp" />
                        <div class="grid-container">
                            <asp:GridView ID="ResolvedTicketsGrid" runat="server" AutoGenerateColumns="True"></asp:GridView>
                        </div>
                    </fieldset>



                    <!-- Customer Accounts and Subscribed Service Plans -->
                    <fieldset>
                        <legend>Customer Accounts and Subscribed Service Plans</legend>
                        <asp:Button ID="ViewAccountsAndPlansButton" runat="server" Text="View Accounts and Plans" OnClick="ViewAccountsAndPlans_Click" CssClass="asp" />
                        <div class="grid-container">
                            <asp:GridView ID="AccountsAndPlansGrid" runat="server" AutoGenerateColumns="True"></asp:GridView>
                        </div>
                    </fieldset>

                    <!-- Customer Accounts Subscribed to a Plan on a Specific Date -->
                    <fieldset>
                        <legend>Customer Accounts Subscribed to a Plan on a Specific Date</legend>
                        <label for="PlanIDTextBox">Plan ID:</label>
                        <asp:TextBox ID="PlanIDTextBox" runat="server"></asp:TextBox>
                        <label for="SubscriptionDateTextBox">Subscription Date:</label>
                        <asp:TextBox ID="SubscriptionDateTextBox" runat="server" TextMode="Date"></asp:TextBox>
                        <asp:Button ID="ViewAccountsByPlanAndDateButton" runat="server" Text="View Subscriptions" OnClick="ViewAccountsByPlanAndDate_Click" CssClass="asp" />
                        <div class="grid-container">
                            <asp:GridView ID="AccountsByPlanAndDateGrid" runat="server" AutoGenerateColumns="True"></asp:GridView>
                        </div>
                    </fieldset>

                    <!-- Total Usage of Subscribed Plans -->
                    <fieldset>
                        <legend>Total Usage of Subscribed Plans</legend>
                        <label for="MobileNumberTextBox">Mobile Number:</label>
                        <asp:TextBox ID="MobileNumberTextBox" runat="server"></asp:TextBox>
                        <label for="StartDateTextBox">Start Date:</label>
                        <asp:TextBox ID="StartDateTextBox" runat="server" TextMode="Date"></asp:TextBox>
                        <asp:Button ID="ViewTotalUsageButton" runat="server" Text="View Total Usage" OnClick="ViewTotalUsage_Click" CssClass="asp" />
                        <div class="grid-container">
                            <asp:GridView ID="TotalUsageGrid" runat="server" AutoGenerateColumns="True"></asp:GridView>
                        </div>
                    </fieldset>

                    <!-- Remove Benefits for an Account -->
                    <fieldset>
                        <legend>Remove Benefits for an Account</legend>
                        <label for="RemoveBenefitsMobileNumber">Mobile Number:</label>
                        <asp:TextBox ID="RemoveBenefitsMobileNumber" runat="server"></asp:TextBox>
                        <label for="RemoveBenefitsPlanID">Plan ID:</label>
                        <asp:TextBox ID="RemoveBenefitsPlanID" runat="server"></asp:TextBox>
                        <asp:Button ID="RemoveBenefitsButton" runat="server" Text="Remove Benefits" OnClick="RemoveBenefitsButton_Click" CssClass="asp" />
                        <asp:Label ID="RemoveBenefitsStatusLabel" runat="server" ForeColor="Red"></asp:Label>
                    </fieldset>

                    <!-- List SMS Offers for an Account -->
                    <fieldset>
                        <legend>List SMS Offers for an Account</legend>
                        <label for="SMSOffersMobileNumber">Mobile Number:</label>
                        <asp:TextBox ID="SMSOffersMobileNumber" runat="server"></asp:TextBox>
                        <asp:Button ID="ViewSMSOffersButton" runat="server" Text="View SMS Offers" OnClick="ViewSMSOffersButton_Click" CssClass="asp" />
                        <div class="grid-container">
                            <asp:GridView ID="SMSOffersGrid" runat="server" AutoGenerateColumns="True"></asp:GridView>
                        </div>
                    </fieldset>

                    <!-- Wallets and Customer Names -->
                    <fieldset>
                        <legend>Wallets and Customer Names</legend>
                        <asp:Button ID="ViewWalletsButton" runat="server" Text="View Wallets" OnClick="ViewWalletsButton_Click" CssClass="asp" />
                        <div class="grid-container">
                            <asp:GridView ID="WalletsGrid" runat="server" AutoGenerateColumns="True"></asp:GridView>
                        </div>
                    </fieldset>

                    <!-- E-Shops and Redeemed Vouchers -->
                    <fieldset>
                        <legend>E-Shops and Redeemed Vouchers</legend>
                        <asp:Button ID="ViewEShopsButton" runat="server" Text="View E-Shops and Vouchers" OnClick="ViewEShopsButton_Click" CssClass="asp" />
                        <div class="grid-container">
                            <asp:GridView ID="EShopsGrid" runat="server" AutoGenerateColumns="True"></asp:GridView>
                        </div>
                    </fieldset>

                    <!-- Payments and Initiated Accounts -->
                    <fieldset>
                        <legend>Payments and Initiated Accounts</legend>
                        <asp:Button ID="ViewPaymentsButton" runat="server" Text="View Payments" OnClick="ViewPaymentsButton_Click" CssClass="asp" />
                        <div class="grid-container">
                            <asp:GridView ID="PaymentsGrid" runat="server" AutoGenerateColumns="True"></asp:GridView>
                        </div>
                    </fieldset>

                    <!-- Total Cashback Transactions per Wallet -->
                    <fieldset>
                        <legend>Total Cashback Transactions per Wallet</legend>
                        <asp:Button ID="ViewCashbackTransactionsButton" runat="server" Text="View Cashback Transactions" OnClick="ViewCashbackTransactionsButton_Click" CssClass="asp" />
                        <div class="grid-container">
                            <asp:GridView ID="CashbackTransactionsGrid" runat="server" AutoGenerateColumns="True"></asp:GridView>
                        </div>
                    </fieldset>

                    <!-- Accepted Payments and Earned Points -->
                    <fieldset>
                        <legend>Accepted Payments and Earned Points</legend>
                        <label for="MobileNumberTextBox">Mobile Number:</label>
                        <asp:TextBox ID="TextBox1" runat="server"></asp:TextBox>
                        <asp:Button ID="ViewAcceptedPaymentsButton" runat="server" Text="View Payments and Points" OnClick="ViewAcceptedPaymentsButton_Click" CssClass="asp" />
                        <asp:Label ID="PaymentStatusLabel" runat="server" ForeColor="Red"></asp:Label>
                        <div class="grid-container">
                            <asp:GridView ID="AcceptedPaymentsGrid" runat="server" AutoGenerateColumns="True"></asp:GridView>
                        </div>
                    </fieldset>

                    <!-- Cashback Amount for Wallet and Plan -->
                    <fieldset>
                        <legend>Cashback Amount for Wallet and Plan</legend>
                        <label for="WalletIDTextBox">Wallet ID:</label>
                        <asp:TextBox ID="WalletIDTextBox" runat="server"></asp:TextBox>
                        <label for="PlanIDTextBox">Plan ID:</label>
                        <asp:TextBox ID="TextBox2" runat="server"></asp:TextBox>
                        <asp:Button ID="ViewCashbackButton" runat="server" Text="View Cashback Amount" OnClick="ViewCashbackButton_Click" CssClass="asp" />
                        <asp:Label ID="CashbackAmountLabel" runat="server" ForeColor="Blue"></asp:Label>
                        <asp:Label ID="LabelCashbackError" runat="server" Visible="False" ForeColor="Red"></asp:Label>
                    </fieldset>

                    <!-- Average Transaction Amounts -->
                    <fieldset>
                        <legend>Average Transaction Amounts</legend>
                        <label for="WalletIDTextBox">Wallet ID:</label>
                        <asp:TextBox ID="TextBox3" runat="server"></asp:TextBox>
                        <label for="StartDateTextBox">Start Date:</label>
                        <asp:TextBox ID="TextBox4" runat="server" TextMode="Date"></asp:TextBox>
                        <label for="EndDateTextBox">End Date:</label>
                        <asp:TextBox ID="EndDateTextBox" runat="server" TextMode="Date"></asp:TextBox>
                        <asp:Button ID="ViewAverageButton" runat="server" Text="View Average Amount" OnClick="ViewAverageButton_Click" CssClass="asp" />
                        <asp:Label ID="AverageAmountLabel" runat="server" ForeColor="Blue"></asp:Label>
                    </fieldset>

                    <!-- Check Wallet Link -->
                    <fieldset>
                        <legend>Check Wallet Link</legend>
                        <label for="MobileNumberTextBox">Mobile Number:</label>
                        <asp:TextBox ID="TextBox5" runat="server"></asp:TextBox>
                        <asp:Button ID="CheckWalletLinkButton" runat="server" Text="Check Wallet Link" OnClick="CheckWalletLinkButton_Click" CssClass="asp" />
                        <asp:Label ID="WalletLinkStatusLabel" runat="server" ForeColor="Blue"></asp:Label>
                    </fieldset>

                    <!-- Update Total Earned Points -->
                    <fieldset>
                        <legend>Update Total Earned Points</legend>
                        <label for="MobileNumberPointsTextBox">Mobile Number:</label>
                        <asp:TextBox ID="MobileNumberPointsTextBox" runat="server"></asp:TextBox>
                        <asp:Button ID="UpdatePointsButton" runat="server" Text="Update Points" OnClick="UpdatePointsButton_Click" CssClass="asp" />
                        <asp:Label ID="UpdatePointsStatusLabel" runat="server" ForeColor="Blue"></asp:Label>
                    </fieldset>

                </div>
            </div>
        </div>
    </form>
</body>
</html>
