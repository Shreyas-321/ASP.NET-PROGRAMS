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
    public partial class Login : System.Web.UI.Page
    {
        private static readonly string connectionString =
        ConfigurationManager.ConnectionStrings["FnfTraingingConnectionString"].ConnectionString;
        protected void Page_Load(object sender, EventArgs e)
        {

        }
        protected void btnback_Click(object sender, EventArgs e)
        {
            Response.Redirect("User_Validation.aspx");
        }

        protected void btnshow_Click(object sender, EventArgs e)
        {
            string email = txtemail.Text;
            string password = CryptoHelper.Encrypt(txtpassword.Text);
            string query = "select UserId, username, emailid, age from userregistration where userpassword=@Password";
            using (SqlConnection conn = new SqlConnection(connectionString))
            using (SqlCommand cmd = new SqlCommand(query, conn))
            {
                cmd.Parameters.AddWithValue("@Email", email);
                cmd.Parameters.AddWithValue("@Password", password);

                conn.Open();
                using (SqlDataReader reader = cmd.ExecuteReader())
                {
                    if (reader.Read())
                    {
                        // Assuming you have labels like lblUsername, lblEmail, etc.
                     lbl.Text = "User ID: " + reader["userid"].ToString() + "<br />" +
           "Username: " + reader["username"].ToString() + "<br />" +
           "Email: " + reader["emailid"].ToString() + "<br />" +
           "Age: " + reader["age"].ToString();
                    }
                    else
                    {
                        lbl.Text = "Invalid email or password.";
                    }
                }


            }
        }
    }
}