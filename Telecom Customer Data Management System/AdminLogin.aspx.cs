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
    public partial class WebForm1 : System.Web.UI.Page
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
        // Admin Login
        protected void AdminLoginButton_Click(object sender, EventArgs e)
        {
            string adminID = AdminIDTextBox.Text;
            string password = PasswordTextBox.Text;

            if (adminID == "admin123" && password == "password123")
            {
                AdminLoginStatusLabel.Text = "Login Successful";
                AdminLoginStatusLabel.ForeColor = System.Drawing.Color.Green;
                Response.Redirect("Admin.aspx");

            }
            else
            {
                AdminLoginStatusLabel.Text = "Invalid Admin ID or Password";
                AdminLoginStatusLabel.ForeColor = System.Drawing.Color.Red;
            }
        }
    }

}