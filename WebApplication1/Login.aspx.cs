using System;
using System.Configuration;
using System.Data.SqlClient;
using System.Web.UI;

namespace WebApplication1
{
    public partial class Login : System.Web.UI.Page
    {
        string s = ConfigurationManager.ConnectionStrings["constr"].ConnectionString;
        SqlConnection con;
        SqlCommand cmd;

        protected void Page_Load(object sender, EventArgs e)
        {
           getcon();
        }
        void getcon()
        {
            con = new SqlConnection(s);
            con.Open();

        }
        protected void Button1_Click(object sender, EventArgs e)
        {
           getcon();
            cmd = new SqlCommand ("select count(*) from Registration where Email='"+ txtEmail.Text + "' and Password='" + txtPassword.Text + "'",con);
            int count = Convert.ToInt32(cmd.ExecuteScalar());
         
            if (count == 1)
            {
                Response.Redirect("Home.aspx");
            }
            else
            {

            }
        }
    }
}
