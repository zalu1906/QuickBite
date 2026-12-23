using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace QuickBite.staff
{
    public partial class stock_availability : Page
    {
        QuiteBite_bl cs;
        SqlConnection con;
        SqlDataAdapter da;
        DataSet ds;
        string nm;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["unm"] == null || Session["role"] == null || Session["role"].ToString() != "staff")
            {
                Response.Redirect("../login.aspx");
            }
            else
            {
                startcon();
                da = new SqlDataAdapter("select * from reg_tbl where email='" + Session["unm"] + "'", con);
                ds = new DataSet();
                da.Fill(ds);
                nm = ds.Tables[0].Rows[0][1].ToString();

                if (!IsPostBack)
                {
                    lblStaffName.Text = nm;
                    fillcombo();
                    fillgrid();
                }
            }
        }

        void startcon()
        {
            cs = new QuiteBite_bl();
            con = cs.getcon();
        }

        void fillcombo()
        {
            startcon();
            da = new SqlDataAdapter("select * from cat_tbl order by Cat_Id asc", con);
            ds = new DataSet();
            da.Fill(ds);
            ddlCategory.Items.Clear();
            ddlCategory.Items.Add(new ListItem("All Categories", "0"));
            for (int i = 0; i < ds.Tables[0].Rows.Count; i++)
            {
                ddlCategory.Items.Add(new ListItem(ds.Tables[0].Rows[i]["Cat_Name"].ToString(), ds.Tables[0].Rows[i]["Cat_Id"].ToString()));
            }
        }

        void fillgrid()
        {
            startcon();
            int cid = Convert.ToInt32(ddlCategory.SelectedValue);
            ds = cs.select_foods_filter(txtSearch.Text.Trim(), cid, 0);
            GridView1.DataSource = ds;
            GridView1.DataBind();
            lblStockCount.Text = ds.Tables[0].Rows.Count + " Dishes";
        }

        protected void btnFilter_Click(object sender, EventArgs e)
        {
            fillgrid();
        }

        protected void GridView1_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            startcon();
            int fid = Convert.ToInt32(e.CommandArgument);

            if (e.CommandName == "UpdateStock")
            {
                GridViewRow row = ((Button)e.CommandSource).NamingContainer as GridViewRow;
                TextBox txtStk = row.FindControl("txtStock") as TextBox;
                if (txtStk.Text != "")
                {
                    int stk = Convert.ToInt32(txtStk.Text);
                    if (stk < 0)
                    {
                        stk = 0;
                    }
                    string avail = "Sold Out";
                    if (stk > 0)
                    {
                        avail = "Available";
                    }
                    cs.update_food_stock(fid, stk, avail);
                    fillgrid();
                }
            }
            else if (e.CommandName == "ToggleAvail")
            {
                ds = cs.select_food_byid(fid);
                if (ds.Tables[0].Rows.Count > 0)
                {
                    string cur = ds.Tables[0].Rows[0]["Food_Available"].ToString();
                    string next = "Available";
                    if (cur == "Available")
                    {
                        next = "Sold Out";
                    }
                    cs.toggle_food_status(fid, next);
                    fillgrid();
                }
            }
        }

        protected void lnkLogout_Click(object sender, EventArgs e)
        {
            Session.Clear();
            Session.Abandon();
            Response.Redirect("../login.aspx");
        }
    }
}
