<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Customer.aspx.cs" Inherits="Milestone_3.WebForm3" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Customer Panel</title>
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

       .asp:Button {
    background-color: #004080;
    color: white;
    padding: 12px 24px;
    font-size: 1.1rem;
    border: none;
    border-radius: 8px; /* Rounded corners for a more modern look */
    cursor: pointer;
    box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1); /* Soft shadow for depth */
    transition: all 0.3s ease;
    text-transform: uppercase; /* Capitalize text for impact */
    letter-spacing: 1px; /* Slightly spread out the letters */
    font-weight: bold; /* Make the button text stand out */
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
    <script>
        function showSection(sectionId) {
            const sections = document.querySelectorAll('.section');
            sections.forEach(section => section.classList.remove('active'));
            document.getElementById(sectionId).classList.add('active');
        }
    </script>
</head>
<body>
    <form id="form1" runat="server">
        <div>
            <!-- Customer Functionalities Section -->
            <div id="customerSection" class="section">
                <h2>CUSTOMER FUNCTIONALITIES</h2>
            </div>

            <!-- View Service Plans -->
            <fieldset>
                <legend>View Service Plans</legend>
                <asp:Button ID="ViewServicePlansButton" runat="server" Text="View Service Plans" OnClick="ViewServicePlansButton_Click" CssClass="asp" />

                <asp:Label ID="Label2" runat="server" ForeColor="Red" Visible="False" CssClass="error-message"></asp:Label>

                <asp:GridView ID="ServicePlansGrid" runat="server" AutoGenerateColumns="True" />
            </fieldset>


            <fieldset>
                <legend>View Plan Consumption</legend>

                <label for="PlanNameTextBox">Plan Name:</label>
                <asp:TextBox ID="PlanNameTextBox" runat="server"></asp:TextBox>

                <label for="StartDateTextBox">Start Date:</label>
                <asp:TextBox ID="StartDateTextBox" runat="server" TextMode="Date"></asp:TextBox>

                <label for="EndDateTextBox">End Date:</label>
                <asp:TextBox ID="EndDateTextBox" runat="server" TextMode="Date"></asp:TextBox>

                <asp:Button ID="ViewConsumptionButton" runat="server" Text="View Consumption" OnClick="ViewConsumptionButton_Click" />

                <!-- Label to display error or result messages -->
                <asp:Label ID="LabelConsumptionError" runat="server" Visible="False" ForeColor="Red"></asp:Label>

                <!-- GridView to display results -->
                <asp:GridView ID="ConsumptionGrid" runat="server" AutoGenerateColumns="True"></asp:GridView>
            </fieldset>

            <fieldset>
                <legend>Unsubscribed Plans</legend>
                <!-- Input for Mobile Number -->
                <label for="MobileNumberTextBox">Mobile Number:</label>
                <asp:TextBox ID="MobileNumberTextBox" runat="server"></asp:TextBox>

                <!-- Button to Fetch Unsubscribed Plans -->
                <asp:Button ID="ViewUnsubscribedPlansButton" runat="server" Text="View Unsubscribed Plans" OnClick="ViewUnsubscribedPlansButton_Click" />

                <!-- Label for Error Messages -->
                <asp:Label ID="LabelUnsubscribedPlansError" runat="server" Visible="False" ForeColor="Red"></asp:Label>

                <!-- GridView to Display the Unsubscribed Plans -->
                <asp:GridView ID="UnsubscribedPlansGrid" runat="server" AutoGenerateColumns="True"></asp:GridView>
            </fieldset>


            <fieldset>
                <legend>Active Plan Usage for Current Month</legend>
                <label for="MobileNumberTextBox">Mobile Number:</label>
                <asp:TextBox ID="TextBox10" runat="server"></asp:TextBox>
                <asp:Button ID="ViewPlanUsageButton" runat="server" Text="View Usage" OnClick="ViewPlanUsageButton_Click" />
                <!-- Error Label to Display Validation or Database Errors -->
                <asp:Label ID="LabelError" runat="server" Visible="False" ForeColor="Red"></asp:Label>

                <!-- GridView to Display the Usage Data -->
                <asp:GridView ID="PlanUsageGrid" runat="server" AutoGenerateColumns="True"></asp:GridView>
            </fieldset>
            </fieldset>


            <fieldset>
                <legend>Cashback Transactions</legend>

                <!-- Input for National ID -->
                <label for="NationalIDTextBox">Customer National ID:</label>
                <asp:TextBox ID="NationalIDTextBox" runat="server"></asp:TextBox>

                <!-- Button to Fetch Cashback Transactions -->
                <asp:Button ID="Button1" runat="server" Text="View Cashback Transactions" OnClick="ViewCashbackButton_Click" />

                <!-- Label for Error Messages -->
                <asp:Label ID="LabelCashbackError" runat="server" Visible="False" ForeColor="Red"></asp:Label>

                <!-- GridView to Display Cashback Transactions -->
                <asp:GridView ID="CashbackTransactionsGrid" runat="server" AutoGenerateColumns="True"></asp:GridView>
            </fieldset>


            <!-- Customer part 2 -->
            <fieldset>
                <legend>View Active Benefits</legend>
                <!-- Button to Fetch Active Benefits -->
                <asp:Button ID="ViewActiveBenefitsButton" runat="server" Text="View Active Benefits" OnClick="ViewActiveBenefitsButton_Click" />

                <!-- Label for Error Messages -->
                <asp:Label ID="LabelActiveBenefitsError" runat="server" Visible="False" ForeColor="Red"></asp:Label>

                <!-- GridView to Display Benefits -->
                <asp:GridView ID="ActiveBenefitsGrid" runat="server" AutoGenerateColumns="True"></asp:GridView>
            </fieldset>

            <fieldset>
                <legend>Unresolved Technical Support Tickets</legend>
                <!-- Input for Customer National ID -->
                <label for="NationalIDTextBox">Customer National ID:</label>
                <asp:TextBox ID="TextBox11" runat="server"></asp:TextBox>

                <!-- Button to Fetch Unresolved Tickets -->
                <asp:Button ID="ViewUnresolvedTicketsButton" runat="server" Text="View Tickets" OnClick="ViewUnresolvedTicketsButton_Click" />

                <!-- Label for Error Messages -->
                <asp:Label ID="LabelUnresolvedTicketsError" runat="server" Visible="False" ForeColor="Red"></asp:Label>

                <!-- GridView to Display Tickets -->
                <asp:GridView ID="UnresolvedTicketsGrid" runat="server" AutoGenerateColumns="True"></asp:GridView>
            </fieldset>

            <fieldset>
                <legend>Highest Value Voucher</legend>
                <!-- Input for Account's Mobile Number -->
                <label for="MobileNumberTextBox">Mobile Number:</label>
                <asp:TextBox ID="TextBox12" runat="server"></asp:TextBox>

                <!-- Button to Fetch Highest Value Voucher -->
                <asp:Button ID="ViewHighestVoucherButton" runat="server" Text="View Highest Voucher" OnClick="ViewHighestVoucherButton_Click" />

                <!-- Label for Error Messages -->
                <asp:Label ID="LabelHighestVoucherError" runat="server" Visible="False" ForeColor="Red"></asp:Label>

                <!-- GridView to Display Voucher -->
                <asp:GridView ID="HighestVoucherGrid" runat="server" AutoGenerateColumns="True"></asp:GridView>
            </fieldset>

            <fieldset>
                <legend>Remaining Amount for Last Payment</legend>
                <!-- Input for Account's Mobile Number -->
                <label for="MobileNumberTextBox">Mobile Number:</label>
                <asp:TextBox ID="TextBox13" runat="server"></asp:TextBox>

                <!-- Input for Plan Name -->
                <label for="PlanNameTextBox">Plan Name:</label>
                <asp:TextBox ID="TextBox14" runat="server"></asp:TextBox>

                <!-- Button to Fetch Remaining Amount -->
                <asp:Button ID="ViewRemainingAmountButton" runat="server" Text="View Remaining Amount" OnClick="ViewRemainingAmountButton_Click" />

                <!-- Label for Error Messages -->
                <asp:Label ID="LabelRemainingAmountError" runat="server" Visible="False" ForeColor="Red"></asp:Label>

                <!-- GridView to Display the Remaining Amount -->
                <asp:GridView ID="RemainingAmountGrid" runat="server" AutoGenerateColumns="True"></asp:GridView>
            </fieldset>

            <fieldset>
                <legend>Extra Amount for Last Payment</legend>
                <!-- Input for Account's Mobile Number -->
                <label for="MobileNumberTextBox">Mobile Number:</label>
                <asp:TextBox ID="TextBox15" runat="server"></asp:TextBox>

                <!-- Input for Plan Name -->
                <label for="PlanNameTextBox">Plan Name:</label>
                <asp:TextBox ID="TextBox16" runat="server"></asp:TextBox>

                <!-- Button to Fetch Extra Amount -->
                <asp:Button ID="ViewExtraAmountButton" runat="server" Text="View Extra Amount" OnClick="ViewExtraAmountButton_Click" />

                <!-- Label for Error Messages -->
                <asp:Label ID="LabelExtraAmountError" runat="server" Visible="False" ForeColor="Red"></asp:Label>

                <!-- GridView to Display Extra Amount -->
                <asp:GridView ID="ExtraAmountGrid" runat="server" AutoGenerateColumns="True"></asp:GridView>
            </fieldset>

            <fieldset>
                <legend>Top 10 Successful Payments</legend>
                <!-- Input for Mobile Number -->
                <label for="MobileNumberTextBox">Mobile Number:</label>
                <asp:TextBox ID="TextBox17" runat="server"></asp:TextBox>

                <!-- Button to Fetch Payments -->
                <asp:Button ID="ViewTopPaymentsButton" runat="server" Text="View Top Payments" OnClick="ViewTopPaymentsButton_Click" />

                <!-- Label for Error Messages -->
                <asp:Label ID="LabelTopPaymentsError" runat="server" Visible="False" ForeColor="Red"></asp:Label>

                <!-- GridView to Display Payments -->
                <asp:GridView ID="TopPaymentsGrid" runat="server" AutoGenerateColumns="True"></asp:GridView>
            </fieldset>


            <fieldset>
                <legend>View All Shops</legend>
                <!-- Button to Fetch Shop Details -->
                <asp:Button ID="ViewAllShopsButton" runat="server" Text="View All Shops" OnClick="ViewAllShopsButton_Click" />

                <!-- Label for Error Messages -->
                <asp:Label ID="LabelAllShopsError" runat="server" Visible="False" ForeColor="Red"></asp:Label>

                <!-- GridView to Display Shops -->
                <asp:GridView ID="AllShopsGrid" runat="server" AutoGenerateColumns="True"></asp:GridView>
            </fieldset>

            <fieldset>
                <legend>Subscribed Service Plans (Last 5 Months)</legend>
                <!-- Input for Mobile Number -->
                <label for="MobileNumberTextBox">Mobile Number:</label>
                <asp:TextBox ID="TextBox18" runat="server"></asp:TextBox>

                <!-- Button to Fetch Subscribed Plans -->
                <asp:Button ID="ViewSubscribedPlansButton" runat="server" Text="View Subscribed Plans" OnClick="ViewSubscribedPlansButton_Click" />

                <!-- Label for Error Messages -->
                <asp:Label ID="LabelSubscribedPlansError" runat="server" Visible="False" ForeColor="Red"></asp:Label>

                <!-- GridView to Display Plans -->
                <asp:GridView ID="SubscribedPlansGrid" runat="server" AutoGenerateColumns="True"></asp:GridView>
            </fieldset>


            <fieldset>
                <legend>Renew Subscription</legend>

                <!-- Input for Mobile Number -->
                <label for="MobileNumberTextBox">Mobile Number:</label>
                <asp:TextBox ID="TextBox2" runat="server" Height="34px" Width="1139px"></asp:TextBox>

                <!-- Input for Plan ID -->
                <label for="PlanIDTextBox">Plan ID:</label>
                <asp:TextBox ID="PlanIDTextBox" runat="server"></asp:TextBox>

                <!-- Input for Payment Amount -->
                <label for="PaymentAmountTextBox">Payment Amount:</label>
                <asp:TextBox ID="PaymentAmountTextBox" runat="server"></asp:TextBox>

                <!-- Button to Process Subscription Renewal -->
                <asp:Button ID="RenewSubscriptionButton" runat="server" Text="Renew Subscription" OnClick="RenewSubscriptionButton_Click" />

                <!-- Label for Error Messages -->
                <asp:Label ID="LabelRenewSubscriptionError" runat="server" Visible="False" ForeColor="Red"></asp:Label>

                <!-- Label to Display Success Message -->
                <asp:Label ID="LabelRenewalSuccess" runat="server" Visible="False" ForeColor="Green"></asp:Label>
            </fieldset>


            <fieldset>
                <legend>Cashback Amount for Payment and Benefit</legend>

                <!-- Input for Mobile Number -->
                <label for="MobileNumberTextBox">Mobile Number:</label>
                <asp:TextBox ID="TextBox1" runat="server"></asp:TextBox>

                <!-- Input for Payment ID -->
                <label for="PaymentIDTextBox">Payment ID:</label>
                <asp:TextBox ID="PaymentIDTextBox" runat="server"></asp:TextBox>

                <!-- Input for Benefit ID -->
                <label for="BenefitIDTextBox">Benefit ID:</label>
                <asp:TextBox ID="BenefitIDTextBox" runat="server"></asp:TextBox>

                <!-- Button to Fetch Cashback Amount -->
                <asp:Button ID="ViewCashbackButton" runat="server" Text="View Cashback" OnClick="ViewCashbackButton_Click" />

                <!-- Label for Error Messages -->
                <asp:Label ID="Label1" runat="server" Visible="False" ForeColor="Red"></asp:Label>

                <!-- Label to Display Cashback Amount -->
                <asp:Label ID="LabelCashbackAmount" runat="server" Visible="False"></asp:Label>
            </fieldset>

           
            <fieldset>
                <legend>Recharge Balance</legend>

                <!-- Input for Mobile Number -->
                <label for="MobileNumberTextBox">Mobile Number:</label>
                <asp:TextBox ID="TextBox22" runat="server" placeholder="Enter Mobile Number"></asp:TextBox>

                <!-- Input for Payment Amount -->
                <label for="AmountTextBox">Amount:</label>
                <asp:TextBox ID="AmountTextBox" runat="server" placeholder="Enter Amount"></asp:TextBox>

                <!-- Dropdown for Payment Method -->
                <label for="PaymentMethodDropDown">Payment Method:</label>
                <asp:DropDownList ID="PaymentMethodDropDown" runat="server">
                    <asp:ListItem Text="Cash" Value="cash"></asp:ListItem>
                    <asp:ListItem Text="Credit" Value="credit"></asp:ListItem>
                </asp:DropDownList>

                <!-- Button to Recharge Balance -->
                <asp:Button ID="RechargeBalanceButton" runat="server" Text="Recharge Balance" OnClick="RechargeBalanceButton_Click" />

                <!-- Label for Success or Error Messages -->
                <asp:Label ID="RechargeBalanceErrorLabel" runat="server" Visible="False" ForeColor="Red"></asp:Label>
                <asp:Label ID="RechargeBalanceSuccessLabel" runat="server" Visible="False" ForeColor="Green"></asp:Label>
            </fieldset>


            <fieldset>
                <legend>Redeem Voucher</legend>

                <!-- Input for Voucher ID -->
                <label for="VoucherIdTextBox">Voucher ID:</label>
                <asp:TextBox ID="VoucherIdTextBox" runat="server" placeholder="Enter Voucher ID"></asp:TextBox>

                <!-- Button to Redeem Voucher -->
                <asp:Button ID="RedeemVoucherButton" runat="server" Text="Redeem Voucher" OnClick="RedeemVoucherButton_Click" />

                <!-- Label for Success or Error Messages -->
                <asp:Label ID="VoucherRedemptionErrorLabel" runat="server" Visible="False" ForeColor="Red"></asp:Label>
                <asp:Label ID="VoucherRedemptionSuccessLabel" runat="server" Visible="False" ForeColor="Green"></asp:Label>
            </fieldset>


        </div>
    </form>
</body>
</html>
