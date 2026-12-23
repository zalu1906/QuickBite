using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace QuickBite.admin
{
    public partial class dashboard : System.Web.UI.Page
    {
        QuiteBite_bl cs;
        SqlConnection con;
        SqlDataAdapter da;
        DataSet ds;
        string nm;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["unm"] == null || Session["role"] == null || Session["role"].ToString() != "admin")
            {
                Response.Redirect("../login.aspx");
            }
            else
            {
                startcon();
                da = new SqlDataAdapter("select * from reg_tbl where email='" + Session["unm"] + "'", con);
                ds = new DataSet();
                da.Fill(ds);
                if (ds.Tables[0].Rows.Count > 0)
                {
                    nm = ds.Tables[0].Rows[0][1].ToString();
                }

                if (!IsPostBack)
                {
                    lblAdminName.Text = nm;
                    lblTopEmail.Text = Session["unm"].ToString();
                    loadStats();
                    fillRecentOrders();
                    fillTopFoods();
                }
            }
        }

        void startcon()
        {
            cs = new QuiteBite_bl();
            con = cs.getcon();
        }

        void loadStats()
        {
            startcon();
            ds = cs.select_orders("", "All");
            lblTotalOrders.Text = ds.Tables[0].Rows.Count.ToString();

            decimal revenue = 0;
            int pendingCount = 0;
            for (int i = 0; i < ds.Tables[0].Rows.Count; i++)
            {
                string st = ds.Tables[0].Rows[i]["Order_Status"].ToString();
                if (st != "Cancelled")
                {
                    revenue = revenue + Convert.ToDecimal(ds.Tables[0].Rows[i]["Total_Amount"]);
                }
                if (st == "Pending" || st == "Accepted" || st == "Preparing")
                {
                    pendingCount++;
                }
            }
            lblRevenue.Text = revenue.ToString("0.00");
            lblPendingOrders.Text = pendingCount.ToString();

            DataSet dsFood = cs.select_foods();
            lblTotalFoods.Text = dsFood.Tables[0].Rows.Count.ToString();
            int availCount = 0;
            for (int i = 0; i < dsFood.Tables[0].Rows.Count; i++)
            {
                if (dsFood.Tables[0].Rows[i]["Food_Available"].ToString() == "Available")
                {
                    availCount++;
                }
            }
            lblAvailableFoods.Text = availCount.ToString();
        }

        void fillRecentOrders()
        {
            startcon();
            da = new SqlDataAdapter("select top 6 * from order_tbl order by Order_Id desc", con);
            ds = new DataSet();
            da.Fill(ds);
            GridView1.DataSource = ds;
            GridView1.DataBind();
        }

        void fillTopFoods()
        {
            startcon();
            da = new SqlDataAdapter("select top 4 * from food_tbl order by Food_Id asc", con);
            ds = new DataSet();
            da.Fill(ds);
            DataList1.DataSource = ds;
            DataList1.DataBind();
        }

        protected void lnkLogout_Click(object sender, EventArgs e)
        {
            Session.Clear();
            Session.Abandon();
            Response.Redirect("../login.aspx");
        }
    }
}
