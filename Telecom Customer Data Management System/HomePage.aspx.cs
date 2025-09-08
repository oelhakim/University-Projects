using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.Configuration;
using System.Web.UI;
using System.Web.UI.WebControls;


namespace Team_110_Milestone_3
{
    public partial class WebForm1 : System.Web.UI.Page
    {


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

      
        protected void Page_Load(object sender, EventArgs e) { }


        // Redirect to Admin Login Page
        protected void RedirectToAdminLogin(object sender, EventArgs e)
        {
            Response.Redirect("AdminLogin.aspx");
        }

        // Redirect to Customer Login Page
        protected void RedirectToCustomerLogin(object sender, EventArgs e)
        {
            Response.Redirect("CustomerLogin.aspx");
        }

    }

    


}