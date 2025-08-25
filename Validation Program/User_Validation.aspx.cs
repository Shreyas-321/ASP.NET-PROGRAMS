using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace SampleWebformApp
{

    public partial class User_Validation : System.Web.UI.Page
    {
        private static readonly string connectionString =
        ConfigurationManager.ConnectionStrings["FnfTraingingConnectionString"].ConnectionString;
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        
        protected void btnsubmit_Click(object sender, EventArgs e)
        {
            string email= txtemail.Text.Trim();
            using (SqlConnection connection = new SqlConnection(connectionString))
            {
                // Step 1: Check if EmailId already exists
                string checkQuery = "SELECT COUNT(*) FROM UserRegistration WHERE EmailId = @Email";
                SqlCommand checkCommand = new SqlCommand(checkQuery, connection);
                checkCommand.Parameters.AddWithValue("@Email", email);

                connection.Open();
                int count = (int)checkCommand.ExecuteScalar();

                if (count > 0)
                {
                    // Email already exists
                    lbl.Text = "Email ID is already registered. Please log in.";
                    connection.Close();
                }
                else
                {
                    string query = "Insert into UserRegistration (Username, UserPassword, EmailId,Age ) values (@username, @password, @email, @age)";

                    var command = new SqlCommand(query, connection);
                    command.Parameters.Clear();
                    command.Parameters.AddWithValue("@username", txtname.Text);
                    string password = CryptoHelper.Encrypt(txtpassword.Text);
                    command.Parameters.AddWithValue("@password", password);
                    command.Parameters.AddWithValue("@email", txtemail.Text);
                    command.Parameters.AddWithValue("@age", txtage.Text);
                    try
                    {
                       
                        command.ExecuteNonQuery();
                        lbl.Text = "User Registered Successfully";
                    }
                    catch (Exception ex)
                    {
                        lbl.Text = ex.Message;
                    }
                    finally
                    {
                        connection.Close();
                    }
                }
            }






            }

        protected void btnLogin_Click(object sender, EventArgs e)
        {
            Response.Redirect("Login.aspx");
        }
    }
}