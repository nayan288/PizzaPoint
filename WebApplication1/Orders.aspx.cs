using System;
using System.Configuration;
using System.Data.SqlClient;
using System.IO;
using System.Web.UI;

namespace WebApplication1
{
    public partial class Orders : System.Web.UI.Page
    {
        string s = ConfigurationManager.ConnectionStrings["constr"].ConnectionString;
        SqlConnection con;
        SqlCommand cmd;
        string pizimg;

        protected void Page_Load(object sender, EventArgs e)
        {
            getcon();
        }

        void getcon()
        {
            con = new SqlConnection(s);
            con.Open();
        }
        protected void txtname_TextChanged(object sender, EventArgs e)
        {
           
        }

       
        void imageupload()
        {
            if (FileUpload1.HasFile)
            {
                pizimg = "images/" + FileUpload1.FileName;
                FileUpload1.SaveAs(Server.MapPath(pizimg));
            }
        }

        protected void Button1_Click(object sender, EventArgs e)
        {
                imageupload();
                getcon();
                cmd = new SqlCommand("INSERT INTO products (PizzaName, Description, Category, Quantity, MRP, Discount, ImagePath, Status, Topping) VALUES ('" + txtname.Text + "', '" + txtdescription.Text + "', '" + drpcategory.SelectedValue + "', " + txtquantity.Text + ", " + txtmrp.Text + ", " + txtdiscount.Text + ", '" + pizimg + "', '" + drpstatus.SelectedValue + "', '" + drpOptinal.SelectedValue + "')", con);
                cmd.ExecuteNonQuery();
            }
            }
        }

      
    

