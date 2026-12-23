// report namespace
using CrystalDecisions.CrystalReports.Engine;
using CrystalDecisions.Shared;
using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Reflection;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;


namespace QuickBite.user
{
    public partial class my_orders : System.Web.UI.Page
    {
        QuiteBite_bl cs;
        SqlConnection con;
        SqlDataAdapter da;
        DataSet ds;
        string uid, nm;

        private CrystalDecisions.CrystalReports.Engine.ReportDocument
        cr = new CrystalDecisions.CrystalReports.Engine.ReportDocument();
        static string Crypath = "";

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
                    lblNavName.Text = nm;
                    lblCartCount.Text = cs.get_cart_count(Convert.ToInt32(uid)).ToString();
                    fillgrid("all");
                }
            }
        }

        void startcon()
        {
            cs = new QuiteBite_bl();
            con = cs.getcon();
        }

        void fillgrid(string filter)
        {
            startcon();
            ds = cs.select_orders_by_user(Convert.ToInt32(uid), filter);
            GridView1.DataSource = ds;
            GridView1.DataBind();
        }

        protected void btnFilter_Click(object sender, EventArgs e)
        {
            Button b = (Button)sender;
            fillgrid(b.CommandArgument);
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
            else if (e.CommandName == "cmd_receipt")
            {
                Response.Redirect("order-confirmation.aspx?id=" + oid);
            }
            else if (e.CommandName == "cmd_cancel")
            {
                cs.update_order_status(oid, "Cancelled");
                fillgrid("all");
            }
        }

        protected void btnCloseItems_Click(object sender, EventArgs e)
        {
            PanelItems.Visible = false;
        }
        // report button
        protected void btnCrystalReport_Click(object sender, EventArgs e)
        {
            startcon();
            da = new SqlDataAdapter("SELECT * FROM order_tbl o INNER JOIN order_item_tbl oi ON o.Order_Id = oi.Order_Id WHERE o.User_Id = " + uid, con);
            da.Fill(ds);
            string s = Server.MapPath("~/orders_report.xml");
            ds.WriteXmlSchema(s);

            string path = Server.MapPath("~/user/Orders_Report.rpt");
            cr.Load(path);
            cr.SetDataSource(ds.Tables[0]);
            cr.Refresh();
            CrystalReportViewer1.ReportSource = cr;
            cr.ExportToHttpResponse(ExportFormatType.PortableDocFormat,
            Response, true, "order");
        }

        protected void lnkLogout_Click(object sender, EventArgs e)
        {
            Session.Clear();
            Session.Abandon();
            Response.Redirect("../login.aspx");
        }
    }
}
