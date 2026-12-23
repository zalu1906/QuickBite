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
    public partial class dashboard : System.Web.UI.Page
    {
        QuiteBite_bl cs;
        SqlConnection con;
        SqlDataAdapter da;
        DataSet ds;
        string uid, nm;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["unm"] == null)
            {
                Response.Redirect("../login.aspx");
            }
            else
            {
                startcon();
                da = new SqlDataAdapter("select * from reg_tbl where email='" + Session["unm"] + "'", con);
                ds = new DataSet();
                da.Fill(ds);
                uid = ds.Tables[0].Rows[0][0].ToString();
                nm = ds.Tables[0].Rows[0][1].ToString();

                if (!IsPostBack)
                {
                    lblWelcomeName.Text = nm;
                    lblNavName.Text = nm;
                    lblTopEmail.Text = Session["unm"].ToString();
                    filldatalist();
                    fillgrid();
                }
            }
        }

        void startcon()
        {
            cs = new QuiteBite_bl();
            con = cs.getcon();
        }

        void filldatalist()
        {
            startcon();
            DataSet dsFoods = cs.select_popular_foods();
            DataList1.DataSource = dsFoods;
            DataList1.DataBind();
            lblTotalDishes.Text = cs.select_foods().Tables[0].Rows.Count.ToString();

            int cartCnt = cs.get_cart_count(Convert.ToInt32(uid));
            lblCartCount.Text = cartCnt.ToString();
            lblCartSummary.Text = cartCnt.ToString();
        }

        void fillgrid()
        {
            startcon();
            ds = cs.select_orders_by_user(Convert.ToInt32(uid), "all");
            lblOrderCount.Text = ds.Tables[0].Rows.Count.ToString();
            GridViewOrders.DataSource = ds;
            GridViewOrders.DataBind();
        }

        protected void btnQuickSearch_Click(object sender, EventArgs e)
        {
            Response.Redirect("menu.aspx?q=" + txtQuickSearch.Text.Trim());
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
                int id = Convert.ToInt32(e.CommandArgument);
                ViewState["id"] = id;
                startcon();
                int quant = 1;
                cs.addtocart(Convert.ToInt32(uid), Convert.ToInt32(ViewState["id"]), quant);
                Response.Redirect("cart.aspx?id=" + id);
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
