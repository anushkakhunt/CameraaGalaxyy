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
    public partial class Admin_Reg : System.Web.UI.Page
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
        protected void btnsignup_Click(object sender, EventArgs e)
        {
            if (btnsignup.Text == "Create Account")
            {
                getcon();
                cmd = new SqlCommand("insert into Admin_users(Full_name,Email,Password) values('" + txtname.Text + "','" + txteml.Text + "','"+ txtpws.Text + "')", con);

                i = cmd.ExecuteNonQuery();
                if (i > 0)
                {
                    Response.Write("<script>alert('Register Successfully!!')</script>");
                    Response.Redirect("login.aspx");
                }
                else
                {
                    Response.Write("<script>alert('Register Failed!!')</script");
                }
            }
        }
    }
}