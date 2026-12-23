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
    public partial class preparation_queue : Page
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
                    ViewState["stage"] = "Active";
                    fillgrid();
                }
            }
        }

        void startcon()
        {
            cs = new QuiteBite_bl();
            con = cs.getcon();
        }

        void fillgrid()
        {
            startcon();
            string st = "Active";
            if (ViewState["stage"] != null)
            {
                st = ViewState["stage"].ToString();
            }
            ds = cs.select_orders("", st);
            GridView1.DataSource = ds;
            GridView1.DataBind();
        }

        protected void btnStage_Click(object sender, EventArgs e)
        {
            Button b = (Button)sender;
            ViewState["stage"] = b.CommandArgument;
            fillgrid();
        }

        protected void btnRefresh_Click(object sender, EventArgs e)
        {
            fillgrid();
        }

        protected void GridView1_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            startcon();
            int oid = Convert.ToInt32(e.CommandArgument);

            if (e.CommandName == "cmd_items")
            {
                DataSet dso = cs.select_order_byid(oid);
                if (dso.Tables[0].Rows.Count > 0)
                {
                    lblSelectedOrder.Text = dso.Tables[0].Rows[0]["Order_No"].ToString() + " (" + dso.Tables[0].Rows[0]["Token_No"].ToString() + ")";
                }
                ds = cs.select_order_items(oid);
                GridViewItems.DataSource = ds;
                GridViewItems.DataBind();
                PanelItems.Visible = true;
            }
            else if (e.CommandName == "cmd_accept")
            {
                cs.update_order_status(oid, "Accepted");
                fillgrid();
            }
            else if (e.CommandName == "cmd_prep")
            {
                cs.update_order_status(oid, "Preparing");
                fillgrid();
            }
            else if (e.CommandName == "cmd_ready")
            {
                cs.update_order_status(oid, "Ready for Pickup");
                fillgrid();
            }
        }

        protected void btnCloseItems_Click(object sender, EventArgs e)
        {
            PanelItems.Visible = false;
        }

        protected void lnkLogout_Click(object sender, EventArgs e)
        {
            Session.Clear();
            Session.Abandon();
            Response.Redirect("../login.aspx");
        }
    }
}
