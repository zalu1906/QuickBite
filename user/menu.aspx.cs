using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace QuickBite.user
{
    public partial class menu : System.Web.UI.Page
    {
        QuiteBite_bl cs;
        SqlConnection con;
        SqlDataAdapter da;
        DataSet ds;
        string uid, nm;

        protected void Page_Load(object sender, EventArgs e)
        {
            startcon();
            if (Session["unm"] != null)
            {
                da = new SqlDataAdapter("select * from reg_tbl where email='" + Session["unm"] + "'", con);
                ds = new DataSet();
                da.Fill(ds);
                uid = ds.Tables[0].Rows[0][0].ToString();
                nm = ds.Tables[0].Rows[0][1].ToString();
                lblNavName.Text = nm;
                lblCartCount.Text = cs.get_cart_count(Convert.ToInt32(uid)).ToString();
            }
            else
            {
                lblNavName.Text = "Guest";
                lblCartCount.Text = "0";
            }

            if (!IsPostBack)
            {
                fillcombo();
                fillcatdatalist();
                if (Request.QueryString["q"] != null)
                {
                    txtSearch.Text = Request.QueryString["q"].ToString();
                }
                if (Request.QueryString["cat"] != null)
                {
                    ddlCategory.SelectedValue = Request.QueryString["cat"].ToString();
                }
                filldatalist();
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

        void fillcatdatalist()
        {
            startcon();
            ds = cs.select_categories();
            DataListCat.DataSource = ds;
            DataListCat.DataBind();
        }

        protected void DataListCat_ItemCommand(object source, DataListCommandEventArgs e)
        {
            if (e.CommandName == "cmd_cat")
            {
                ddlCategory.SelectedValue = e.CommandArgument.ToString();
                filldatalist();
            }
        }

        void filldatalist()
        {
            startcon();
            int cid = Convert.ToInt32(ddlCategory.SelectedValue);
            int maxPrc = Convert.ToInt32(ddlMaxPrice.SelectedValue);
            ds = cs.select_foods_filter(txtSearch.Text.Trim(), cid, maxPrc);
            DataList1.DataSource = ds;
            DataList1.DataBind();
            lblItemCount.Text = ds.Tables[0].Rows.Count + " Dishes Found";
        }

        protected void btnApply_Click(object sender, EventArgs e)
        {
            filldatalist();
        }

        protected void btnReset_Click(object sender, EventArgs e)
        {
            txtSearch.Text = "";
            ddlCategory.SelectedIndex = 0;
            ddlMaxPrice.SelectedIndex = 0;
            filldatalist();
        }

        protected void DataList1_ItemCommand(object source, DataListCommandEventArgs e)
        {
            if (e.CommandName == "cmd_vdl")
            {
                int id = Convert.ToInt32(e.CommandArgument);
                ViewState["id"] = id;
                Response.Redirect("food-details.aspx?id=" + id);
            }
            else if (e.CommandName == "cmd_addc")
            {
                if (Session["unm"] == null)
                {
                    Response.Redirect("../login.aspx");
                }
                else
                {
                    int id = Convert.ToInt32(e.CommandArgument);
                    ViewState["id"] = id;
                    startcon();
                    int quant = 1;
                    cs.addtocart(Convert.ToInt32(uid), Convert.ToInt32(ViewState["id"]), quant);
                    Response.Redirect("cart.aspx?id=" + id);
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
