using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
// report namespace
using CrystalDecisions.CrystalReports.Engine;
using CrystalDecisions.Shared;

namespace QuickBite.admin
{
    public partial class manage_orders : System.Web.UI.Page
    {
        QuiteBite_bl cs;
        SqlConnection con;
        SqlDataAdapter da;
        DataSet ds;
        string nm;

        private CrystalDecisions.CrystalReports.Engine.ReportDocument
        cr = new CrystalDecisions.CrystalReports.Engine.ReportDocument();
        static string Crypath = "";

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
            ds = cs.select_orders(txtSearch.Text.Trim(), ddlStatus.SelectedValue);
            GridView1.DataSource = ds;
            GridView1.DataBind();
        }

        protected void btnFilter_Click(object sender, EventArgs e)
        {
            fillgrid();
        }

        protected void GridView1_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            startcon();
            int oid = Convert.ToInt32(e.CommandArgument);

            if (e.CommandName == "cmd_view")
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
            else if (e.CommandName == "cmd_comp")
            {
                cs.update_order_status(oid, "Completed");
                fillgrid();
            }
            else if (e.CommandName == "cmd_cancel")
            {
                cs.update_order_status(oid, "Cancelled");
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

        // report button
        protected void btnCrystalReport_Click(object sender, EventArgs e)
        {
            startcon();
            da = new SqlDataAdapter("select * from order_tbl", con);
            ds = new DataSet();
            da.Fill(ds);
            string s = Server.MapPath("~/order.xml");
            ds.WriteXmlSchema(s);

            string path = Server.MapPath("~/admin/Order_Info.rpt");
            cr.Load(path);
            cr.SetDataSource(ds.Tables[0]);
            cr.Refresh();
            CrystalReportViewer1.ReportSource = cr;
            cr.ExportToHttpResponse(ExportFormatType.PortableDocFormat,
            Response, true, "Orders");
        }

    }
}

namespace QuickBite
{
    public class manage_orders : QuickBite.admin.manage_orders
    {
    }
}
