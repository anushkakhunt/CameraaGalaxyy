using System;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;

namespace CameraaGalaxyy.Admin
{
    public partial class Product : System.Web.UI.Page
    {
        string s = ConfigurationManager.ConnectionStrings["constr"].ConnectionString;
        SqlConnection con;
        SqlCommand cmd;
        SqlDataAdapter da;
        DataSet ds;
        String fnm;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                fillcombo();
                fillgrid();
            }
        }

        void getcon()
        {
            con = new SqlConnection(s);
            if (con.State == ConnectionState.Closed)
                con.Open();
        }

        void imgupload()
        {
            if (fldimg.HasFile)
            {
                fnm = "../images/" + fldimg.FileName;
                fldimg.SaveAs(Server.MapPath(fnm));
            }
        }

        void fillcombo()
        {
            getcon();
            da = new SqlDataAdapter("SELECT Id, SelectCategory FROM Cat_tbl", con);
            ds = new DataSet();
            da.Fill(ds);

            ddlCategory.DataSource = ds;
            ddlCategory.DataTextField = "SelectCategory";
            ddlCategory.DataValueField = "Id";
            ddlCategory.DataBind();

            ddlCategory.Items.Insert(0, new ListItem("--Select Category--", "0"));
        }

        void fillgrid()
        {
            getcon();
            da = new SqlDataAdapter("SELECT * FROM prt_tbl", con);
            ds = new DataSet();
            da.Fill(ds);
            GridView1.DataSource = ds;
            GridView1.DataBind();
        }

        protected void btnSave_Click(object sender, EventArgs e)
        {
            getcon();
            imgupload();

            if (btnSave.Text == "Save ")
            {
                string qry = "INSERT INTO prt_tbl (CategoryId, Name, Description, Price, Stock, Status, Image) " +
                             "VALUES ('" + ddlCategory.SelectedValue + "', '" + txtcnm.Text + "', '" + txtdn.Text + "', '" +
                             txtpc.Text + "', '" + txtStock.Text + "', '" + ddlStatus.SelectedValue + "', '" + fnm + "')";

                cmd = new SqlCommand(qry, con);
                cmd.ExecuteNonQuery();
                fillgrid();
            }
            else
            {
                string qry = "UPDATE prt_tbl SET " +
                             "CategoryId='" + ddlCategory.SelectedValue + "', " +
                             "Name='" + txtcnm.Text + "', " +
                             "Description='" + txtdn.Text + "', " +
                             "Price='" + txtpc.Text + "', " +
                             "Stock='" + txtStock.Text + "', " +
                             "Status='" + ddlStatus.SelectedValue + "' " +
                             "WHERE Id='" + ViewState["id"] + "'";

                cmd = new SqlCommand(qry, con);
                cmd.ExecuteNonQuery();
                fillgrid();
                btnSave.Text = "Save";
            }
        }

        void select()
        {
            getcon();
            string qry = "SELECT * FROM prt_tbl WHERE Id='" + ViewState["id"] + "'";
            da = new SqlDataAdapter(qry, con);
            ds = new DataSet();
            da.Fill(ds);

            if (ds.Tables[0].Rows.Count > 0)
            {
                txtcnm.Text = ds.Tables[0].Rows[0]["Name"].ToString();
                ddlCategory.SelectedValue = ds.Tables[0].Rows[0]["CategoryId"].ToString();
                txtdn.Text = ds.Tables[0].Rows[0]["Description"].ToString();
                txtpc.Text = ds.Tables[0].Rows[0]["Price"].ToString();
                txtStock.Text = ds.Tables[0].Rows[0]["Stock"].ToString();
                ddlStatus.SelectedValue = ds.Tables[0].Rows[0]["Status"].ToString();
            }
        }

        protected void GridView1_RowCommand(object sender, GridViewCommandEventArgs e)
        { 
            if (e.CommandName == "cmd_edt")
            {
                int id = Convert.ToInt32(e.CommandArgument);
                ViewState["id"] = id;
                btnSave.Text = "Update";
                select();
            }
            else if (e.CommandName == "cmd_dlt")
            {
                int id = Convert.ToInt32(e.CommandArgument);
                getcon();
                string qry = "DELETE FROM prt_tbl WHERE Id='" + id + "'";
                cmd = new SqlCommand(qry, con);
                cmd.ExecuteNonQuery();
                fillgrid();
            }
        }
    }
}
