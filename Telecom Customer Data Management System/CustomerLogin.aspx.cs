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
    public partial class WebForm4 : System.Web.UI.Page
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


        // Customer Login
        protected void LoginButton_Click(object sender, EventArgs e)
        {
            string mobileNumber = MobileNumberTextBox.Text.Trim();
            string password = PasswordTextBox.Text.Trim();

            // Validate the input
            if (string.IsNullOrEmpty(mobileNumber) || string.IsNullOrEmpty(password))
            {
                LoginErrorLabel.Text = "Please enter both mobile number and password.";
                LoginErrorLabel.Visible = true;
                return;
            }

            string query = "SELECT COUNT(*) FROM customer_account WHERE mobileNo = @mobileNo AND pass = @pass";
            SqlParameter[] parameters = {
        new SqlParameter("@mobileNo", mobileNumber),
        new SqlParameter("@pass", password)

    };

            try
            {
                // Execute the query and check if the user exists
                int userCount = (int)ExecuteScalar(query, parameters);

                if (userCount > 0)
                {
                    // Successful login: redirect to the user's dashboard or home page
                    Response.Redirect("Customer.aspx");
                }
                else
                {
                    // Invalid credentials
                    LoginErrorLabel.Text = "Invalid mobile number or password.";
                    LoginErrorLabel.Visible = true;
                }
            }
            catch (Exception ex)
            {
                // Handle any errors (e.g., database connection issues)
                LoginErrorLabel.Text = "Error: " + ex.Message;
                LoginErrorLabel.Visible = true;
            }
        }

        // Helper method to execute scalar queries (for COUNT or single value queries)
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


    }
}