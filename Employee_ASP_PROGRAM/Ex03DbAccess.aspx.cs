using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Drawing;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace SampleWebformApp
{
    public partial class Ex03DbAccess : System.Web.UI.Page
    {
        public readonly string strCon = @"Data Source=(localdb)\MSSQLLocalDB;Initial Catalog=Fnftraining;Integrated Security=True;Encrypt=False";

        protected void Page_Load(object sender, EventArgs e)
        {
            //var strCon = @"Data Source=(localdb)\MSSQLLocalDB;Initial Catalog=Fnftraining;Integrated Security=True;Encrypt=False";

            //ConfigurationManager.ConnectionStrings["FnfTraingingConnectionString"].ConnectionString;

            using (var con = new SqlConnection(strCon))
            {
                var cmd = con.CreateCommand();
                cmd.CommandText = "select *from DeptTable";

                try
                {
                    con.Open();
                    var reader = cmd.ExecuteReader();
                    while (reader.Read())
                    {
                        ListBox1.Items.Add(new ListItem { Text = reader[1].ToString(), Value = reader[0].ToString() });
                    }
                }
                catch (Exception ex) { throw ex; }
                finally
                {
                    con.Close();
                }
            }

        }

        protected void TextBox1_TextChanged(object sender, EventArgs e)
        {

        }

        protected void MakeChanges_Click(object sender, EventArgs e)
        {
            const string strinsert = "Insert into Employee (EmpName, EmpSalary, EmpAddress, DepId) values (@empname, @empsalary, @empaddress, @depid)";
            using (var con = new SqlConnection(strCon))
            {
                var cmd = new SqlCommand(strinsert, con);
                cmd.Parameters.AddWithValue("@empname", TextBox1.Text);
                cmd.Parameters.AddWithValue("@empsalary", TextBox2.Text);
                cmd.Parameters.AddWithValue("@empaddress", TextBox3.Text);
                cmd.Parameters.AddWithValue("@depid", ListBox1.SelectedValue);
                //cmd.Parameters.AddWithValue("@empid", TextBox4.Text); // Assuming TextBox4 is for EmpId
                con.Open();
                cmd.ExecuteNonQuery();
                con.Close();
                Response.Write("Employee inserted successfully");
            }
        }

        protected void Button1_Click(object sender, EventArgs e)
        {
            string query = "delete from Employee where empid=@empid";
            using (var con = new SqlConnection(strCon))
            {
                var cmd = new SqlCommand(query, con);
                var empid = textEmpId.Text;
                cmd.Parameters.AddWithValue("@empid", empid);
                con.Open();
                int record = cmd.ExecuteNonQuery();
                con.Close();
                Response.Write($"{record} are the rows effected");

            }
        }

        protected void Button2_Click(object sender, EventArgs e)
        {
            var query = "update Employee set EmpName=@Empname where empid=@empid";
            using (var con = new SqlConnection(strCon))
            {
                var cmd = new SqlCommand(query, con);
                cmd.Parameters.AddWithValue("@empid", textEmpId.Text);
                cmd.Parameters.AddWithValue("@empname", TextBox1.Text);
                con.Open();
                int record = cmd.ExecuteNonQuery();
                con.Close();
                if (record == 0)
                {
                    Response.Write("the record is not found");
                }
                else
                {
                    Response.Write("the data is updated");
                }




            }
        }



        protected void Button4_Click(object sender, EventArgs e)
        {
            using (var con = new SqlConnection(strCon))
            {
                string query = "SELECT EmpName, EmpSalary, EmpAddress, DepId, EmpId FROM Employee";

                var cmd = new SqlCommand(query, con);
                var adapter = new SqlDataAdapter(cmd);
                var table = new DataTable();
                
                
                    adapter.Fill(table);
                    GridView1.DataSource = table; // assuming your grid is named dataGridView1
                    GridView1.DataBind();
                

                    

            }
        }

        protected void Button5_Click(object sender, EventArgs e)
        {
            string query = "SELECT EmpName, EmpSalary, EmpAddress, DepId, EmpId FROM Employee where EmpId=@empid";
            using (var con = new SqlConnection(strCon))
            {
               
                var cmd = new SqlCommand(query, con);
                cmd.Parameters.AddWithValue("@empid", textEmpId.Text);
                
                var adapter = new SqlDataAdapter(cmd);
                var table = new DataTable();
                
                if (table.Rows.Count == 0)
                {
                    Response.Write("the employee id is not found");
                }
                else
                {

                    adapter.Fill(table);
                    GridView1.DataSource = table; // assuming your grid is named dataGridView1
                    GridView1.DataBind();
                }
            }
        }
    }
}