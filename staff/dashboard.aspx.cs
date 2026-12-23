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
    public partial class dashboard : Page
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
            ds = cs.select_orders("", "All");
            int pend = 0, prep = 0, ready = 0, comp = 0;

            for (int i = 0; i < ds.Tables[0].Rows.Count; i++)
            {
                string st = ds.Tables[0].Rows[i]["Order_Status"].ToString();
                if (st == "Pending") pend++;
                else if (st == "Accepted" || st == "Preparing") prep++;
                else if (st == "Ready for Pickup") ready++;
                else if (st == "Completed") comp++;
            }

            lblPending.Text = pend.ToString();
            lblPreparing.Text = prep.ToString();
            lblReady.Text = ready.ToString();
            lblCompleted.Text = comp.ToString();
            lblSidePending.Text = (pend + prep).ToString();
            lblSideReady.Text = ready.ToString();

            DataSet dsActive = cs.select_orders("", "Active");
            GridView1.DataSource = dsActive;
            GridView1.DataBind();
        }

        protected void GridView1_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            startcon();
            int oid = Convert.ToInt32(e.CommandArgument);

            if (e.CommandName == "cmd_accept")
            {
                cs.update_order_status(oid, "Accepted");
            }
            else if (e.CommandName == "cmd_prep")
            {
                cs.update_order_status(oid, "Preparing");
            }
            else if (e.CommandName == "cmd_ready")
            {
                cs.update_order_status(oid, "Ready for Pickup");
            }
            fillgrid();
        }

        protected void lnkLogout_Click(object sender, EventArgs e)
        {
            Session.Clear();
            Session.Abandon();
            Response.Redirect("../login.aspx");
        }
    }
}
