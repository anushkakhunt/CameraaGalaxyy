using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;
using System.Data;
using System.Configuration;


namespace CameraaGalaxyy.Admin
{
    public partial class WebForm1 : System.Web.UI.Page
    {
        string s = ConfigurationManager.ConnectionStrings["constr"].ConnectionString;
        SqlConnection con;
        SqlDataAdapter da;
        DataSet ds;
        SqlCommand cmd;
        int i;
        protected void Page_Load(object sender, EventArgs e)
        {
            getcon();
        }
        void getcon()
        {
            con = new SqlConnection(s);
            con.Open();
        }

        protected void btnsign_Click(object sender, EventArgs e)
        {
            if (txteml.Text != null && txtpsw.Text != null)
            {
                cmd = new SqlCommand("select count(*) from Admin_users where Email='" + txteml.Text + "' and Password = '" + txtpsw.Text + "'", con);
                i = Convert.ToInt32(cmd.ExecuteScalar());

                if(i>0)
                {
                    Session["user"] = txteml.Text;

                    Response.Redirect("Index.aspx");
                }
                
            }
            
        }
    }
}