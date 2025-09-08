using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.Configuration;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Milestone_3
{
    public partial class WebForm3 : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        private void ExecuteNonQuery(string query, SqlParameter[] parameters = null)
        {
            string connectionString = WebConfigurationManager.ConnectionStrings["Milestone2DB_Insertions"].ToString();
            using (SqlConnection connection = new SqlConnection(connectionString))
            {
                using (SqlCommand command = new SqlCommand(query, connection))
                {
                    if (parameters != null)
                    {
                        command.Parameters.AddRange(parameters);
                    }
                    connection.Open();
                    command.ExecuteNonQuery();
                }
            }
        }

        private DataTable ExecuteQuery(string query, SqlParameter[] parameters = null)
        {
            // Connection string from Web.config
            string connectionString = WebConfigurationManager.ConnectionStrings["Milestone2DB_Insertions"].ToString();

            try
            {
                // Establish the connection
                using (SqlConnection connection = new SqlConnection(connectionString))
                {
                    // Prepare the command
                    using (SqlCommand command = new SqlCommand(query, connection))
                    {
                        // Add parameters if provided
                        if (parameters != null)
                        {
                            command.Parameters.AddRange(parameters);
                        }

                        // Execute the query using SqlDataAdapter
                        using (SqlDataAdapter adapter = new SqlDataAdapter(command))
                        {
                            // Create a DataTable to store the result
                            DataTable resultTable = new DataTable();
                            adapter.Fill(resultTable); // Fill the DataTable with data
                            return resultTable; // Return the DataTable
                        }
                    }
                }
            }
            catch (SqlException ex)
            {
                // Log the exception (optional)
                // LogError(ex);

                // Display a user-friendly message to the user
                LabelError.Visible = true;
                LabelError.Text = "An error occurred while fetching the service plans. Please try again later.";
                return null; // Return null in case of error
            }
            catch (Exception ex)
            {
                // Log the exception (optional)
                // LogError(ex);

                // Display a user-friendly message to the user
                LabelError.Visible = true;
                LabelError.Text = "An unexpected error occurred. Please try again later.";
                return null; // Return null in case of error
            }
        }

        // Function to handle the "View Service Plans" button click
        protected void ViewServicePlansButton_Click(object sender, EventArgs e)
        {
            // SQL query to fetch all the service plans
            string query = "SELECT * FROM Service_plan"; // Modify as per your schema

            // Execute the query and bind the result to the GridView
            DataTable servicePlans = ExecuteQuery(query);
            if (servicePlans != null)
            {
                ServicePlansGrid.DataSource = servicePlans;  // Set data source of GridView
                ServicePlansGrid.DataBind(); // Bind the results to the GridView
            }
        }


        protected void ViewConsumptionButton_Click(object sender, EventArgs e)
{
    string planName = PlanNameTextBox.Text.Trim();
    DateTime startDate, endDate;

    // Validate input values
    if (string.IsNullOrEmpty(planName))
    {
        DisplayConsumptionError("Please enter a plan name.");
        return;
    }

    if (!DateTime.TryParse(StartDateTextBox.Text, out startDate))
    {
        DisplayConsumptionError("Invalid start date. Please select a valid date.");
        return;
    }

    if (!DateTime.TryParse(EndDateTextBox.Text, out endDate))
    {
        DisplayConsumptionError("Invalid end date. Please select a valid date.");
        return;
    }

    // Ensure the end date is not before the start date
    if (endDate < startDate)
    {
        DisplayConsumptionError("End date cannot be earlier than the start date.");
        return;
    }

    // Query the database using the function
    string query = "SELECT * FROM dbo.Consumption(@Plan_name, @start_date, @end_date)";
    SqlParameter[] parameters = {
        new SqlParameter("@Plan_name", planName),
        new SqlParameter("@start_date", startDate),
        new SqlParameter("@end_date", endDate)
    };

    try
    {
        // Execute the query and bind the results to the GridView
        DataTable result = ExecuteQuery(query, parameters);

        if (result.Rows.Count > 0)
        {
            ConsumptionGrid.DataSource = result;
            ConsumptionGrid.DataBind();

            // Clear any previous error messages
            LabelConsumptionError.Visible = false;
        }
        else
        {
            // No data found for the given criteria
            DisplayConsumptionError("No consumption data found for the specified plan and date range.");
        }
    }
    catch (SqlException sqlEx)
    {
        DisplayConsumptionError("Database error: " + sqlEx.Message);
    }
    catch (Exception ex)
    {
        DisplayConsumptionError("An unexpected error occurred: " + ex.Message);
    }
}

// Helper method to display error messages
private void DisplayConsumptionError(string message)
{
    LabelConsumptionError.Visible = true;
    LabelConsumptionError.Text = message;
    LabelConsumptionError.ForeColor = System.Drawing.Color.Red;

    // Clear GridView data in case of an error
    ConsumptionGrid.DataSource = null;
    ConsumptionGrid.DataBind();
}

        protected void ViewUnsubscribedPlansButton_Click(object sender, EventArgs e)
        {
            string mobileNumber = MobileNumberTextBox.Text;

            // Validate the mobile number
            if (string.IsNullOrEmpty(mobileNumber) || mobileNumber.Length != 11)
            {
                DisplayUnsubscribedPlansError("Invalid mobile number. Please enter a valid 11-digit number.");
                return;
            }

            string query = "EXEC Unsubscribed_Plans @mobile_num";
            SqlParameter[] parameters = {
        new SqlParameter("@mobile_num", mobileNumber)
    };

            try
            {
                // Execute the query and bind results to the GridView
                DataTable result = ExecuteQuery(query, parameters);

                if (result.Rows.Count > 0)
                {
                    UnsubscribedPlansGrid.DataSource = result;
                    UnsubscribedPlansGrid.DataBind();

                    // Clear any previous error messages
                    LabelUnsubscribedPlansError.Visible = false;
                }
                else
                {
                    // Display message if no unsubscribed plans are found
                    DisplayUnsubscribedPlansError("No unsubscribed plans found for the specified mobile number.");
                }
            }
            catch (SqlException sqlEx)
            {
                // Handle SQL-specific exceptions
                DisplayUnsubscribedPlansError("Database error: " + sqlEx.Message);
            }
            catch (Exception ex)
            {
                // Handle general exceptions
                DisplayUnsubscribedPlansError("An unexpected error occurred: " + ex.Message);
            }
        }
        // Helper method to display error messages
        private void DisplayUnsubscribedPlansError(string message)
        {
            LabelUnsubscribedPlansError.Visible = true;
            LabelUnsubscribedPlansError.Text = message;
            LabelUnsubscribedPlansError.ForeColor = System.Drawing.Color.Red;

            // Clear GridView data in case of an error
            UnsubscribedPlansGrid.DataSource = null;
            UnsubscribedPlansGrid.DataBind();
        }

        protected void ViewPlanUsageButton_Click(object sender, EventArgs e)
        {
            string mobileNumber = MobileNumberTextBox.Text;

            if (string.IsNullOrEmpty(mobileNumber) || mobileNumber.Length != 11)
            {
                // Display error for invalid input
                DisplayError("Invalid mobile number. Please enter a valid 11-digit number.");
                return;
            }

            string query = "SELECT * FROM dbo.Usage_Plan_CurrentMonth(@mobile_num)";
            SqlParameter[] parameters = {
        new SqlParameter("@mobile_num", mobileNumber)
    };

            try
            {
                DataTable result = ExecuteQuery(query, parameters);

                if (result.Rows.Count > 0)
                {
                    PlanUsageGrid.DataSource = result;
                    PlanUsageGrid.DataBind();
                }
                else
                {
                    // Display message if no data is found
                    DisplayError("No usage data found for the specified mobile number during the current month.");
                }
            }
            catch (SqlException sqlEx)
            {
                // Handle SQL-specific exceptions
                DisplayError("Database error: " + sqlEx.Message);
            }
            catch (Exception ex)
            {
                // Handle general exceptions
                DisplayError("An unexpected error occurred: " + ex.Message);
            }
        }
        // Helper method to display error messages
        private void DisplayError(string message)
        {
            // Optionally, you can set up a Label for errors and update it
            LabelError.Visible = true;
            LabelError.Text = message;
            LabelError.ForeColor = System.Drawing.Color.Red;

            // Optionally clear the GridView if there's an error
            PlanUsageGrid.DataSource = null;
            PlanUsageGrid.DataBind();
        }

        // Function to handle the "View Cashback Transactions" button click
        protected void ViewCashbackButton_Click(object sender, EventArgs e)
        {
            try
            {
                // Retrieve the National ID input from the textbox
                int nationalID = int.Parse(NationalIDTextBox.Text); // Ensure the input is an integer

                // SQL query to call the Cashback_Wallet_Customer function with the provided National ID
                string query = "SELECT * FROM dbo.Cashback_Wallet_Customer(@nationalID)";

                // Create the parameter for National ID
                SqlParameter[] parameters = {
            new SqlParameter("@nationalID", nationalID)
        };

                // Execute the query and bind the result to the GridView
                DataTable cashbackData = ExecuteQuery(query, parameters);

                if (cashbackData != null && cashbackData.Rows.Count > 0)
                {
                    CashbackTransactionsGrid.DataSource = cashbackData;
                    CashbackTransactionsGrid.DataBind(); // Bind the data to the GridView
                }
                else
                {
                    // Display a message when no data is found
                    LabelError.Visible = true;
                    LabelError.Text = "No cashback transactions found for this National ID.";
                }
            }
            catch (FormatException ex)
            {
                // Handle invalid input format (non-numeric National ID)
                LabelError.Visible = true;
                LabelError.Text = "Please enter a valid numeric National ID.";
            }
            catch (Exception ex)
            {
                // General exception handling
                LabelError.Visible = true;
                LabelError.Text = "An error occurred: " + ex.Message;
            }
        }


        // Helper method to display error messages
        private void DisplayCashbackError(string message)
        {
            LabelCashbackError.Visible = true;
            LabelCashbackError.Text = message;
            LabelCashbackError.ForeColor = System.Drawing.Color.Red;

            // Clear GridView data in case of an error
            CashbackTransactionsGrid.DataSource = null;
            CashbackTransactionsGrid.DataBind();
        }

        // Customer part 2
        protected void ViewActiveBenefitsButton_Click(object sender, EventArgs e)
        {
            string query = "SELECT * FROM allBenefits";

            try
            {
                // Execute query and bind results to GridView
                DataTable result = ExecuteQuery(query);

                if (result.Rows.Count > 0)
                {
                    ActiveBenefitsGrid.DataSource = result;
                    ActiveBenefitsGrid.DataBind();

                    // Hide error label if data is displayed
                    LabelActiveBenefitsError.Visible = false;
                }
                else
                {
                    // No active benefits found
                    DisplayActiveBenefitsError("No active benefits found.");
                }
            }
            catch (SqlException sqlEx)
            {
                // Handle SQL-specific exceptions
                DisplayActiveBenefitsError("Database error: " + sqlEx.Message);
            }
            catch (Exception ex)
            {
                // Handle general exceptions
                DisplayActiveBenefitsError("An unexpected error occurred: " + ex.Message);
            }
        }
        // Helper method to display error messages
        private void DisplayActiveBenefitsError(string message)
        {
            LabelActiveBenefitsError.Visible = true;
            LabelActiveBenefitsError.Text = message;
            LabelActiveBenefitsError.ForeColor = System.Drawing.Color.Red;

            // Clear GridView data in case of an error
            ActiveBenefitsGrid.DataSource = null;
            ActiveBenefitsGrid.DataBind();
        }

        protected void ViewUnresolvedTicketsButton_Click(object sender, EventArgs e)
        {
            string nationalID = NationalIDTextBox.Text;

            // Validate input
            if (string.IsNullOrEmpty(nationalID) || !int.TryParse(nationalID, out int parsedNationalID))
            {
                DisplayUnresolvedTicketsError("Invalid National ID. Please enter a valid integer.");
                return;
            }

            string query = "EXEC Ticket_Account_Customer @NID";
            SqlParameter[] parameters = {
        new SqlParameter("@NID", parsedNationalID)
    };

            try
            {
                // Execute query and bind results to GridView
                DataTable result = ExecuteQuery(query, parameters);

                if (result.Rows.Count > 0)
                {
                    UnresolvedTicketsGrid.DataSource = result;
                    UnresolvedTicketsGrid.DataBind();

                    // Hide error label if data is displayed
                    LabelUnresolvedTicketsError.Visible = false;
                }
                else
                {
                    // No unresolved tickets found
                    DisplayUnresolvedTicketsError("No unresolved tickets found for the specified National ID.");
                }
            }
            catch (SqlException sqlEx)
            {
                // Handle SQL-specific exceptions
                DisplayUnresolvedTicketsError("Database error: " + sqlEx.Message);
            }
            catch (Exception ex)
            {
                // Handle general exceptions
                DisplayUnresolvedTicketsError("An unexpected error occurred: " + ex.Message);
            }
        }
        // Helper method to display error messages
        private void DisplayUnresolvedTicketsError(string message)
        {
            LabelUnresolvedTicketsError.Visible = true;
            LabelUnresolvedTicketsError.Text = message;
            LabelUnresolvedTicketsError.ForeColor = System.Drawing.Color.Red;

            // Clear GridView data in case of an error
            UnresolvedTicketsGrid.DataSource = null;
            UnresolvedTicketsGrid.DataBind();
        }

        protected void ViewHighestVoucherButton_Click(object sender, EventArgs e)
        {
            string mobileNumber = MobileNumberTextBox.Text;

            // Validate input
            if (string.IsNullOrEmpty(mobileNumber) || mobileNumber.Length != 11)
            {
                DisplayHighestVoucherError("Invalid mobile number. Please enter a valid 11-digit number.");
                return;
            }

            string query = "EXEC Account_Highest_Voucher @mobile_num";
            SqlParameter[] parameters = {
        new SqlParameter("@mobile_num", mobileNumber)
    };

            try
            {
                // Execute query and bind results to GridView
                DataTable result = ExecuteQuery(query, parameters);

                if (result.Rows.Count > 0)
                {
                    HighestVoucherGrid.DataSource = result;
                    HighestVoucherGrid.DataBind();

                    // Hide error label if data is displayed
                    LabelHighestVoucherError.Visible = false;
                }
                else
                {
                    // No voucher found
                    DisplayHighestVoucherError("No vouchers found for the specified mobile number.");
                }
            }
            catch (SqlException sqlEx)
            {
                // Handle SQL-specific exceptions
                DisplayHighestVoucherError("Database error: " + sqlEx.Message);
            }
            catch (Exception ex)
            {
                // Handle general exceptions
                DisplayHighestVoucherError("An unexpected error occurred: " + ex.Message);
            }
        }

        // Helper method to display error messages
        private void DisplayHighestVoucherError(string message)
        {
            LabelHighestVoucherError.Visible = true;
            LabelHighestVoucherError.Text = message;
            LabelHighestVoucherError.ForeColor = System.Drawing.Color.Red;

            // Clear GridView data in case of an error
            HighestVoucherGrid.DataSource = null;
            HighestVoucherGrid.DataBind();
        }

        protected void ViewRemainingAmountButton_Click(object sender, EventArgs e)
        {
            string mobileNumber = MobileNumberTextBox.Text;
            string planName = PlanNameTextBox.Text;

            // Validate input
            if (string.IsNullOrEmpty(mobileNumber) || mobileNumber.Length != 11)
            {
                DisplayRemainingAmountError("Invalid mobile number. Please enter a valid 11-digit number.");
                return;
            }

            if (string.IsNullOrEmpty(planName))
            {
                DisplayRemainingAmountError("Plan name cannot be empty.");
                return;
            }

            string query = "SELECT dbo.Remaining_plan_amount(@mobile_num, @plan_name) AS RemainingAmount";
            SqlParameter[] parameters = {
        new SqlParameter("@mobile_num", mobileNumber),
        new SqlParameter("@plan_name", planName)
    };

            try
            {
                // Execute query and bind results to GridView
                DataTable result = ExecuteQuery(query, parameters);

                if (result.Rows.Count > 0 && result.Rows[0]["RemainingAmount"] != DBNull.Value)
                {
                    RemainingAmountGrid.DataSource = result;
                    RemainingAmountGrid.DataBind();

                    // Hide error label if data is displayed
                    LabelRemainingAmountError.Visible = false;
                }
                else
                {
                    // No remaining amount found
                    DisplayRemainingAmountError("No data found for the specified inputs.");
                }
            }
            catch (SqlException sqlEx)
            {
                // Handle SQL-specific exceptions
                DisplayRemainingAmountError("Database error: " + sqlEx.Message);
            }
            catch (Exception ex)
            {
                // Handle general exceptions
                DisplayRemainingAmountError("An unexpected error occurred: " + ex.Message);
            }
        }

        // Helper method to display error messages
        private void DisplayRemainingAmountError(string message)
        {
            LabelRemainingAmountError.Visible = true;
            LabelRemainingAmountError.Text = message;
            LabelRemainingAmountError.ForeColor = System.Drawing.Color.Red;

            // Clear GridView data in case of an error
            RemainingAmountGrid.DataSource = null;
            RemainingAmountGrid.DataBind();
        }

        protected void ViewExtraAmountButton_Click(object sender, EventArgs e)
        {
            string mobileNumber = MobileNumberTextBox.Text;
            string planName = PlanNameTextBox.Text;

            // Validate input
            if (string.IsNullOrEmpty(mobileNumber) || mobileNumber.Length != 11)
            {
                DisplayExtraAmountError("Invalid mobile number. Please enter a valid 11-digit number.");
                return;
            }

            if (string.IsNullOrEmpty(planName))
            {
                DisplayExtraAmountError("Plan name cannot be empty.");
                return;
            }

            string query = "SELECT dbo.Extra_plan_amount(@mobile_num, @plan_name) AS ExtraAmount";
            SqlParameter[] parameters = {
        new SqlParameter("@mobile_num", mobileNumber),
        new SqlParameter("@plan_name", planName)
    };

            try
            {
                // Execute query and bind results to GridView
                DataTable result = ExecuteQuery(query, parameters);

                if (result.Rows.Count > 0 && result.Rows[0]["ExtraAmount"] != DBNull.Value)
                {
                    ExtraAmountGrid.DataSource = result;
                    ExtraAmountGrid.DataBind();

                    // Hide error label if data is displayed
                    LabelExtraAmountError.Visible = false;
                }
                else
                {
                    // No extra amount found
                    DisplayExtraAmountError("No data found for the specified inputs.");
                }
            }
            catch (SqlException sqlEx)
            {
                // Handle SQL-specific exceptions
                DisplayExtraAmountError("Database error: " + sqlEx.Message);
            }
            catch (Exception ex)
            {
                // Handle general exceptions
                DisplayExtraAmountError("An unexpected error occurred: " + ex.Message);
            }
        }

        // Helper method to display error messages
        private void DisplayExtraAmountError(string message)
        {
            LabelExtraAmountError.Visible = true;
            LabelExtraAmountError.Text = message;
            LabelExtraAmountError.ForeColor = System.Drawing.Color.Red;

            // Clear GridView data in case of an error
            ExtraAmountGrid.DataSource = null;
            ExtraAmountGrid.DataBind();
        }

        protected void ViewTopPaymentsButton_Click(object sender, EventArgs e)
        {
            string mobileNumber = MobileNumberTextBox.Text;

            // Validate input
            if (string.IsNullOrEmpty(mobileNumber) || mobileNumber.Length != 11)
            {
                DisplayTopPaymentsError("Invalid mobile number. Please enter a valid 11-digit number.");
                return;
            }

            string query = "EXEC Top_Successful_Payments @mobile_num";
            SqlParameter[] parameters = {
        new SqlParameter("@mobile_num", mobileNumber)
    };

            try
            {
                // Execute query and bind results to GridView
                DataTable result = ExecuteQuery(query, parameters);

                if (result.Rows.Count > 0)
                {
                    TopPaymentsGrid.DataSource = result;
                    TopPaymentsGrid.DataBind();

                    // Clear any previous error messages
                    LabelTopPaymentsError.Visible = false;
                }
                else
                {
                    // No payments found
                    DisplayTopPaymentsError("No successful payments found for the specified mobile number.");
                }
            }
            catch (SqlException sqlEx)
            {
                // Handle SQL-specific exceptions
                DisplayTopPaymentsError("Database error: " + sqlEx.Message);
            }
            catch (Exception ex)
            {
                // Handle general exceptions
                DisplayTopPaymentsError("An unexpected error occurred: " + ex.Message);
            }
        }
        // Helper method to display error messages
        private void DisplayTopPaymentsError(string message)
        {
            LabelTopPaymentsError.Visible = true;
            LabelTopPaymentsError.Text = message;
            LabelTopPaymentsError.ForeColor = System.Drawing.Color.Red;

            // Clear GridView data in case of an error
            TopPaymentsGrid.DataSource = null;
            TopPaymentsGrid.DataBind();
        }
        protected void ViewAllShopsButton_Click(object sender, EventArgs e)
        {
            string query = "SELECT * FROM allShops";

            try
            {
                // Execute query and bind results to GridView
                DataTable result = ExecuteQuery(query);

                if (result.Rows.Count > 0)
                {
                    AllShopsGrid.DataSource = result;
                    AllShopsGrid.DataBind();

                    // Hide error label if data is displayed
                    LabelAllShopsError.Visible = false;
                }
                else
                {
                    // No shops found
                    DisplayAllShopsError("No shops found in the database.");
                }
            }
            catch (SqlException sqlEx)
            {
                // Handle SQL-specific exceptions
                DisplayAllShopsError("Database error: " + sqlEx.Message);
            }
            catch (Exception ex)
            {
                // Handle general exceptions
                DisplayAllShopsError("An unexpected error occurred: " + ex.Message);
            }
        }



        // Helper method to display error messages
        private void DisplayAllShopsError(string message)
        {
            LabelAllShopsError.Visible = true;
            LabelAllShopsError.Text = message;
            LabelAllShopsError.ForeColor = System.Drawing.Color.Red;

            // Clear GridView data in case of an error
            AllShopsGrid.DataSource = null;
            AllShopsGrid.DataBind();
        }


   

        protected void ViewSubscribedPlansButton_Click(object sender, EventArgs e)
        {
            string mobileNumber = MobileNumberTextBox.Text;

            // Validate input
            if (string.IsNullOrEmpty(mobileNumber) || mobileNumber.Length != 11)
            {
                DisplaySubscribedPlansError("Invalid mobile number. Please enter a valid 11-digit number.");
                return;
            }

            string query = "SELECT * FROM dbo.Subscribed_plans_5_Months(@mobile_num)";
            SqlParameter[] parameters = {
        new SqlParameter("@mobile_num", mobileNumber)
    };

            try
            {
                // Execute query and bind results to GridView
                DataTable result = ExecuteQuery(query, parameters);

                if (result.Rows.Count > 0)
                {
                    SubscribedPlansGrid.DataSource = result;
                    SubscribedPlansGrid.DataBind();

                    // Hide error label if data is displayed
                    LabelSubscribedPlansError.Visible = false;
                }
                else
                {
                    // No plans found
                    DisplaySubscribedPlansError("No subscribed plans found in the last 5 months for the specified mobile number.");
                }
            }
            catch (SqlException sqlEx)
            {
                // Handle SQL-specific exceptions
                DisplaySubscribedPlansError("Database error: " + sqlEx.Message);
            }
            catch (Exception ex)
            {
                // Handle general exceptions
                DisplaySubscribedPlansError("An unexpected error occurred: " + ex.Message);
            }
        }

        // Helper method to display error messages
        private void DisplaySubscribedPlansError(string message)
        {
            LabelSubscribedPlansError.Visible = true;
            LabelSubscribedPlansError.Text = message;
            LabelSubscribedPlansError.ForeColor = System.Drawing.Color.Red;

            // Clear GridView data in case of an error
            SubscribedPlansGrid.DataSource = null;
            SubscribedPlansGrid.DataBind();
        }

        protected void RenewSubscriptionButton_Click(object sender, EventArgs e)
        {
            string mobileNumber = MobileNumberTextBox.Text;
            int planID;
            decimal paymentAmount;

            // Validate mobile number
            if (string.IsNullOrEmpty(mobileNumber))
            {
                DisplayRenewSubscriptionError("Mobile number cannot be empty.");
                return;
            }

            if (mobileNumber.Length != 11 || !mobileNumber.All(char.IsDigit))
            {
                // Check if the number is exactly 11 digits and only contains numbers
                DisplayRenewSubscriptionError("Invalid mobile number. Please enter a valid 11-digit number.");
                return;
            }

            // Validate Plan ID
            if (!int.TryParse(PlanIDTextBox.Text, out planID))
            {
                DisplayRenewSubscriptionError("Invalid plan ID. Please enter a valid numeric value.");
                return;
            }

            // Validate Payment Amount
            if (!decimal.TryParse(PaymentAmountTextBox.Text, out paymentAmount) || paymentAmount <= 0)
            {
                DisplayRenewSubscriptionError("Invalid payment amount. Please enter a positive number.");
                return;
            }

            // SQL query to renew subscription
            string query = "EXEC Initiate_plan_payment @mobile_num, @plan_id, @payment_amount";
            SqlParameter[] parameters = {
        new SqlParameter("@mobile_num", mobileNumber),
        new SqlParameter("@plan_id", planID),
        new SqlParameter("@payment_amount", paymentAmount)
    };

            try
            {
                ExecuteNonQuery(query, parameters);
                DisplayRenewSubscriptionError("Subscription renewed successfully.", isSuccess: true);
            }
            catch (SqlException sqlEx)
            {
                DisplayRenewSubscriptionError("Database error: " + sqlEx.Message);
            }
            catch (Exception ex)
            {
                DisplayRenewSubscriptionError("An unexpected error occurred: " + ex.Message);
            }
        }



        // Helper method to display error or success messages
        private void DisplayRenewSubscriptionError(string message, bool isSuccess = false)
        {
            LabelRenewSubscriptionError.Visible = true;
            LabelRenewSubscriptionError.Text = message;
            LabelRenewSubscriptionError.ForeColor = isSuccess ? System.Drawing.Color.Green : System.Drawing.Color.Red;
        }


     
        protected void RechargeBalanceButton_Click(object sender, EventArgs e)
        {
            string mobileNumber = MobileNumberTextBox.Text;  // Mobile number entered by the user
            decimal amount = decimal.Parse(AmountTextBox.Text); // Amount entered by the user
            string paymentMethod = PaymentMethodDropDown.SelectedValue; // Payment method selected by the user

            try
            {
                // Database connection string (replace with actual details)
                string connectionString = "Server=(localdb)\\MSSQLLocalDB;Database=Milestone2DB_Insertions;User Id=customer123;Password=password123;";

                using (SqlConnection conn = new SqlConnection(connectionString))
                {
                    conn.Open();

                    // Command to execute stored procedure
                    using (SqlCommand cmd = new SqlCommand("RechargeBalance", conn))
                    {
                        cmd.CommandType = CommandType.StoredProcedure;

                        // Add parameters for the mobile number, amount, and payment method
                        cmd.Parameters.AddWithValue("@mobile_num", mobileNumber);
                        cmd.Parameters.AddWithValue("@amount", amount);
                        cmd.Parameters.AddWithValue("@payment_method", paymentMethod);

                        // Execute the stored procedure
                        cmd.ExecuteNonQuery();
                    }
                }

                // Display success message
                RechargeBalanceSuccessLabel.Text = "Balance recharged successfully!";
                RechargeBalanceSuccessLabel.Visible = true;
                RechargeBalanceErrorLabel.Visible = false;
            }
            catch (Exception ex)
            {
                // Display error message if something goes wrong
                RechargeBalanceErrorLabel.Text = "Error: " + ex.Message;
                RechargeBalanceErrorLabel.Visible = true;
                RechargeBalanceSuccessLabel.Visible = false;
            }
        }


        protected void RedeemVoucherButton_Click(object sender, EventArgs e)
        {
            string voucherId = VoucherIdTextBox.Text;  // Voucher ID entered by the user

            try
            {
                // Database connection string (replace with actual details)
                string connectionString = "Server=(localdb)\\MSSQLLocalDB;Database=Milestone2DB_Insertions;User Id=customer123;Password=password123;";

                using (SqlConnection conn = new SqlConnection(connectionString))
                {
                    conn.Open();

                    // Command to execute stored procedure
                    using (SqlCommand cmd = new SqlCommand("RedeemVoucher", conn))
                    {
                        cmd.CommandType = CommandType.StoredProcedure;

                        // Add parameters for voucher ID
                        cmd.Parameters.AddWithValue("@voucher_id", voucherId);

                        // Execute the stored procedure
                        cmd.ExecuteNonQuery();
                    }
                }

                // Display success message
                VoucherRedemptionSuccessLabel.Text = "Voucher redeemed successfully!";
                VoucherRedemptionSuccessLabel.Visible = true;
                VoucherRedemptionErrorLabel.Visible = false;
            }
            catch (Exception ex)
            {
                // Display error message if something goes wrong
                VoucherRedemptionErrorLabel.Text = "Error: " + ex.Message;
                VoucherRedemptionErrorLabel.Visible = true;
                VoucherRedemptionSuccessLabel.Visible = false;
            }
        }
    }
}