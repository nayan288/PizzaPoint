using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI.WebControls;

namespace WebApplication1
{
    public partial class Contact : System.Web.UI.Page
    {
        string s = "Data Source=(LocalDB)\\MSSQLLocalDB;AttachDbFilename=C:\\Users\\Hp\\source\\repos\\WebApplication1\\WebApplication1\\App_Data\\usermsg.mdf;Integrated Security=True";
        SqlConnection con;
        SqlCommand cmd;

        protected void Page_Load(object sender, EventArgs e)
        {
            
        }

        protected void btnSubmit_Click(object sender, EventArgs e)
        {
            
            con = new SqlConnection(s);
            con.Open();


            cmd = new SqlCommand("insert  into usermsg()values()",con);

            try
            {
                
                cmd.ExecuteNonQuery();

                
                PanelMessage.Visible = true;
                PanelError.Visible = false;

               
                ClearFormFields();
            }
            catch (Exception ex)
            {
                
                PanelError.Visible = true;
                PanelMessage.Visible = false;
                PanelError.Controls.Add(new Literal { Text = "Error: " + ex.Message });
            }
            finally
            {
                
                con.Close();
            }
        }

    
        private void ClearFormFields()
        {
            txtName.Text = string.Empty;
            txtEmail.Text = string.Empty;
            txtMessage.Text = string.Empty;
        }
    }
}
