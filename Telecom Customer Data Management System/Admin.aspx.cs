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
    public partial class WebForm2 : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }



        private DataTable ExecuteQuery(string query, SqlParameter[] parameters = null)
        {
            String connectionString = WebConfigurationManager.ConnectionStrings["Milestone2DB_Insertions"].ToString();
            using (SqlConnection connection = new SqlConnection(connectionString))
            {
                using (SqlCommand command = new SqlCommand(query, connection))
                {
                    if (parameters != null)
                    {
                        command.Parameters.AddRange(parameters);
                    }
                    using (SqlDataAdapter adapter = new SqlDataAdapter(command))
                    {
                        DataTable resultTable = new DataTable();
                        adapter.Fill(resultTable);
                        return resultTable;
                    }
                }
            }
        }

        protected void ViewCashbackButton_Click(object sender, EventArgs e)
        {
            int walletID;
            int planID;

            // Validate input values
            if (!int.TryParse(WalletIDTextBox.Text, out walletID))
            {
                DisplayCashbackError("Invalid Wallet ID. Please enter a valid numeric value.");
                return;
            }

            if (!int.TryParse(PlanIDTextBox.Text, out planID))
            {
                DisplayCashbackError("Invalid Plan ID. Please enter a valid numeric value.");
                return;
            }

            string query = "EXEC Wallet_Cashback_Amount @WalletID, @PlanID";
            SqlParameter[] parameters = {
        new SqlParameter("@WalletID", walletID),
        new SqlParameter("@PlanID", planID)
    };

            try
            {
                // Execute the query and fetch the result
                DataTable result = ExecuteQuery(query, parameters);

                if (result.Rows.Count > 0)
                {
                    // Display the total cashback amount
                    CashbackAmountLabel.Text = "Total Cashback: " + result.Rows[0]["TotalCashback"].ToString();
                    CashbackAmountLabel.Visible = true;

                    // Clear any previous error messages
                    LabelCashbackError.Visible = false;
                }
                else
                {
                    // No cashback found for the given input
                    DisplayCashbackError("No cashback found for the specified wallet and plan.");
                }
            }
            catch (SqlException sqlEx)
            {
                // Handle SQL-specific exceptions
                DisplayCashbackError("Database error: " + sqlEx.Message);
            }
            catch (Exception ex)
            {
                // Handle general exceptions
                DisplayCashbackError("An unexpected error occurred: " + ex.Message);
            }
        }

        // Helper method to display error messages
        private void DisplayCashbackError(string message)
        {
            LabelCashbackError.Visible = true;
            LabelCashbackError.Text = message;
            LabelCashbackError.ForeColor = System.Drawing.Color.Red;

            // Clear any data in case of an error
            CashbackAmountLabel.Visible = false;
        }

        protected void ViewCustomerAccountsAndPlans_Click(object sender, EventArgs e)
        {
            string query = "SELECT * FROM customerAccountsSubscribedPlans";
            AccountsAndPlansGrid.DataSource = ExecuteQuery(query);
            AccountsAndPlansGrid.DataBind();
        }

        // Add remaining admin and customer functionalities similarly

        protected void ViewStoresAndVouchers_Click(object sender, EventArgs e)
        {
            string query = "SELECT * FROM PhysicalStoreVouchers";
            StoresGrid.DataSource = ExecuteQuery(query);
            StoresGrid.DataBind();
        }
        protected void ViewResolvedTickets_Click(object sender, EventArgs e)
        {
            string query = "SELECT * FROM allResolvedTickets";
            ResolvedTicketsGrid.DataSource = ExecuteQuery(query);
            ResolvedTicketsGrid.DataBind();

        }


        // View Customer Profiles
        protected void ViewCustomerProfiles_Click(object sender, EventArgs e)
        {
            string query = "SELECT * FROM allCustomerAccounts";
            CustomerProfilesGrid.DataSource = ExecuteQuery(query);
            CustomerProfilesGrid.DataBind();
        }

        protected void ViewAccountsAndPlans_Click(object sender, EventArgs e)
        {
            // Call the stored procedure
            string query = "EXEC Account_Plan";
            AccountsAndPlansGrid.DataSource = ExecuteQuery(query);
            AccountsAndPlansGrid.DataBind();
        }

        protected void ViewAccountsByPlanAndDate_Click(object sender, EventArgs e)
        {
            // Get user input
            int planId = int.Parse(PlanIDTextBox.Text);
            DateTime subscriptionDate = DateTime.Parse(SubscriptionDateTextBox.Text);

            // Query to use the function
            string query = "SELECT * FROM dbo.Account_Plan_date(@sub_date, @plan_id)";
            SqlParameter[] parameters = {
        new SqlParameter("@sub_date", subscriptionDate),
        new SqlParameter("@plan_id", planId)
    };

            AccountsByPlanAndDateGrid.DataSource = ExecuteQuery(query, parameters);
            AccountsByPlanAndDateGrid.DataBind();
        }

        protected void ViewTotalUsage_Click(object sender, EventArgs e)
        {
            // Get user input
            string mobileNumber = MobileNumberTextBox.Text;
            DateTime startDate = DateTime.Parse(StartDateTextBox.Text);

            // Query to use the function
            string query = "SELECT * FROM dbo.Account_Usage_Plan(@mobile_num, @start_date)";
            SqlParameter[] parameters = {
        new SqlParameter("@mobile_num", mobileNumber),
        new SqlParameter("@start_date", startDate)
    };

            TotalUsageGrid.DataSource = ExecuteQuery(query, parameters);
            TotalUsageGrid.DataBind();
        }
        protected void RemoveBenefitsButton_Click(object sender, EventArgs e)
        {
            // Get user input
            string mobileNumber = RemoveBenefitsMobileNumber.Text;
            int planId;

            if (!int.TryParse(RemoveBenefitsPlanID.Text, out planId))
            {
                RemoveBenefitsStatusLabel.Text = "Invalid Plan ID.";
                return;
            }

            string query = "EXEC Benefits_Account @mobile_num, @plan_id";
            SqlParameter[] parameters = {
        new SqlParameter("@mobile_num", mobileNumber),
        new SqlParameter("@plan_id", planId)
    };
            try
            {
                ExecuteNonQuery(query, parameters);
                RemoveBenefitsStatusLabel.ForeColor = System.Drawing.Color.Green;
                RemoveBenefitsStatusLabel.Text = "Benefits successfully removed.";
            }
            catch (Exception ex)
            {
                RemoveBenefitsStatusLabel.ForeColor = System.Drawing.Color.Red;
                RemoveBenefitsStatusLabel.Text = "Error: " + ex.Message;
            }
        }
        // Helper method for executing non-query SQL commands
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

        protected void ViewSMSOffersButton_Click(object sender, EventArgs e)
        {
            // Get user input
            string mobileNumber = SMSOffersMobileNumber.Text;

            // Query to use the function
            string query = "SELECT * FROM dbo.Account_SMS_Offers(@mobile_num)";
            SqlParameter[] parameters = {
        new SqlParameter("@mobile_num", mobileNumber)
    };

            SMSOffersGrid.DataSource = ExecuteQuery(query, parameters);
            SMSOffersGrid.DataBind();
        }

        //ADMIN PART 2
        protected void ViewWalletsButton_Click(object sender, EventArgs e)
        {
            // Query the CustomerWallet view
            string query = "SELECT * FROM CustomerWallet";
            WalletsGrid.DataSource = ExecuteQuery(query);
            WalletsGrid.DataBind();
        }

        protected void ViewEShopsButton_Click(object sender, EventArgs e)
        {
            // Query the E_shopVouchers view
            string query = "SELECT * FROM E_shopVouchers";
            EShopsGrid.DataSource = ExecuteQuery(query);
            EShopsGrid.DataBind();
        }

        protected void ViewPaymentsButton_Click(object sender, EventArgs e)
        {
            // Query the AccountPayments view
            string query = "SELECT * FROM AccountPayments";
            PaymentsGrid.DataSource = ExecuteQuery(query);
            PaymentsGrid.DataBind();
        }

        protected void ViewCashbackTransactionsButton_Click(object sender, EventArgs e)
        {
            // Query the Num_of_cashback view
            string query = "SELECT * FROM Num_of_cashback";
            CashbackTransactionsGrid.DataSource = ExecuteQuery(query);
            CashbackTransactionsGrid.DataBind();
        }
        protected void ViewAcceptedPaymentsButton_Click(object sender, EventArgs e)
        {
            string mobileNumber = MobileNumberTextBox.Text;
            string query = "EXEC Account_Payment_Points @mobile_num";
            SqlParameter[] parameters = {
        new SqlParameter("@mobile_num", mobileNumber)
    };

            try
            {
                AcceptedPaymentsGrid.DataSource = ExecuteQuery(query, parameters);
                AcceptedPaymentsGrid.DataBind();
                PaymentStatusLabel.ForeColor = System.Drawing.Color.Green;
                PaymentStatusLabel.Text = "Data retrieved successfully.";
            }
            catch (Exception ex)
            {
                PaymentStatusLabel.ForeColor = System.Drawing.Color.Red;
                PaymentStatusLabel.Text = "Error: " + ex.Message;
            }
        }


        // Helper method to execute scalar queries
        private object ExecuteScalar(string query, SqlParameter[] parameters = null)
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
                    return command.ExecuteScalar();
                }
            }
        }
        protected void ViewAverageButton_Click(object sender, EventArgs e)
        {
            // Retrieve user inputs
            int walletID;
            DateTime startDate, endDate;

            if (!int.TryParse(WalletIDTextBox.Text, out walletID) ||
                !DateTime.TryParse(StartDateTextBox.Text, out startDate) ||
                !DateTime.TryParse(EndDateTextBox.Text, out endDate))
            {
                AverageAmountLabel.ForeColor = System.Drawing.Color.Red;
                AverageAmountLabel.Text = "Invalid input. Please check the data entered.";
                return;
            }

            string query = "SELECT dbo.Wallet_Transfer_Amount(@walletID, @start_date, @end_date)";
            SqlParameter[] parameters = {
        new SqlParameter("@walletID", walletID),
        new SqlParameter("@start_date", startDate),
        new SqlParameter("@end_date", endDate)
    };
            try
            {
                object result = ExecuteScalar(query, parameters);
                if (result != null)
                {
                    AverageAmountLabel.ForeColor = System.Drawing.Color.Blue;
                    AverageAmountLabel.Text = "Average Transaction Amount: " + result.ToString() + " EGP";
                }
                else
                {
                    AverageAmountLabel.ForeColor = System.Drawing.Color.Red;
                    AverageAmountLabel.Text = "No transactions found for the given input.";
                }
            }
            catch (Exception ex)
            {
                AverageAmountLabel.ForeColor = System.Drawing.Color.Red;
                AverageAmountLabel.Text = "Error: " + ex.Message;
            }
        }

        protected void CheckWalletLinkButton_Click(object sender, EventArgs e)
        {
            string mobileNumber = MobileNumberTextBox.Text;

            if (string.IsNullOrEmpty(mobileNumber) || mobileNumber.Length != 11)
            {
                WalletLinkStatusLabel.ForeColor = System.Drawing.Color.Red;
                WalletLinkStatusLabel.Text = "Invalid mobile number. Please enter a valid 11-digit number.";
                return;
            }

            string query = "SELECT dbo.Wallet_MobileNo(@mobile_num)";
            SqlParameter[] parameters = {
        new SqlParameter("@mobile_num", mobileNumber)
    };

            try
            {
                object result = ExecuteScalar(query, parameters);
                if (result != null && (int)result == 1)
                {
                    WalletLinkStatusLabel.ForeColor = System.Drawing.Color.Green;
                    WalletLinkStatusLabel.Text = "The mobile number is linked to a wallet.";
                }
                else
                {
                    WalletLinkStatusLabel.ForeColor = System.Drawing.Color.Red;
                    WalletLinkStatusLabel.Text = "The mobile number is NOT linked to a wallet.";
                }
            }
            catch (Exception ex)
            {
                WalletLinkStatusLabel.ForeColor = System.Drawing.Color.Red;
                WalletLinkStatusLabel.Text = "Error: " + ex.Message;
            }
        }
        protected void UpdatePointsButton_Click(object sender, EventArgs e)
        {
            string mobileNumber = MobileNumberPointsTextBox.Text;

            if (string.IsNullOrEmpty(mobileNumber) || mobileNumber.Length != 11)
            {
                UpdatePointsStatusLabel.ForeColor = System.Drawing.Color.Red;
                UpdatePointsStatusLabel.Text = "Invalid mobile number. Please enter a valid 11-digit number.";
                return;
            }

            string query = "EXEC Total_Points_Account @mobile_num";
            SqlParameter[] parameters = {
        new SqlParameter("@mobile_num", mobileNumber)
    };

            try
            {
                ExecuteNonQuery(query, parameters);
                UpdatePointsStatusLabel.ForeColor = System.Drawing.Color.Green;
                UpdatePointsStatusLabel.Text = "Total points updated successfully.";
            }
            catch (Exception ex)
            {
                UpdatePointsStatusLabel.ForeColor = System.Drawing.Color.Red;
                UpdatePointsStatusLabel.Text = "Error: " + ex.Message;
            }
        }
    }
}