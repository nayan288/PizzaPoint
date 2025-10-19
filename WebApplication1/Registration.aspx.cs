using System;
using System.Configuration;
using System.Data.SqlClient;
using System.Web.UI;

namespace WebApplication1
{
    public partial class Registration : System.Web.UI.Page
    {
        string s = ConfigurationManager.ConnectionStrings["constr"].ConnectionString;
        SqlConnection con;
        SqlCommand cmd;

        protected void Page_Load(object sender, EventArgs e)
        {
           
        }

        protected void btnSubmit_Click(object sender, EventArgs e)
        {
            con = new SqlConnection(s);
            string query = "insert into Registration(Name,Email,Phone,Address,Password,ConfirmPassword) values('"
                + txtName.Text + "','"
                + txtEmail.Text + "','"
                + txtPhone.Text + "','"
                + txtAddress.Text + "','"
                + txtPassword.Text + "','"
                + txtConfirmPassword.Text + "')";

            cmd = new SqlCommand(query, con);

            con.Open();
            cmd.ExecuteNonQuery();
            con.Close();

            Response.Redirect("Login.aspx");
        }

        protected void Button1_Click(object sender, EventArgs e)
        {
            Response.Redirect("Login.aspx");
        }
    }
}
