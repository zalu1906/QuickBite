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
    public partial class sales_reports : System.Web.UI.Page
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
                    loadReport();
                }
            }
        }

        void startcon()
        {
            cs = new QuiteBite_bl();
            con = cs.getcon();
        }

        void loadReport()
        {
            startcon();
            ds = cs.select_orders("", "All");
            GridViewOrders.DataSource = ds;
            GridViewOrders.DataBind();

            int validCount = 0;
            decimal totalRev = 0;
            for (int i = 0; i < ds.Tables[0].Rows.Count; i++)
            {
                string st = ds.Tables[0].Rows[i]["Order_Status"].ToString();
                if (st != "Cancelled")
                {
                    validCount++;
                    totalRev = totalRev + Convert.ToDecimal(ds.Tables[0].Rows[i]["Total_Amount"]);
                }
            }

            lblTotalOrders.Text = validCount.ToString();
            lblTotalRevenue.Text = totalRev.ToString("0.00");
            if (validCount > 0)
            {
                lblAvgOrder.Text = (totalRev / validCount).ToString("0.00");
            }
            else
            {
                lblAvgOrder.Text = "0.00";
            }

            DataSet dsItems = cs.select_sales_by_item();
            GridViewItems.DataSource = dsItems;
            GridViewItems.DataBind();
        }

        protected void btnExportCsv_Click(object sender, EventArgs e)
        {
            startcon();
            ds = cs.select_orders("", "All");
            string csv = "Order_No,Token_No,Cust_Name,Cust_Email,Pickup_Slot,Total_Amount,Order_Status\n";
            for (int i = 0; i < ds.Tables[0].Rows.Count; i++)
            {
                DataRow r = ds.Tables[0].Rows[i];
                csv = csv + r["Order_No"] + "," + r["Token_No"] + "," + r["Cust_Name"] + "," + r["Cust_Email"] + "," + r["Pickup_Slot"] + "," + r["Total_Amount"] + "," + r["Order_Status"] + "\n";
            }
            Response.Clear();
            Response.Buffer = true;
            Response.AddHeader("content-disposition", "attachment;filename=QuickBite_Sales_Report.csv");
            Response.Charset = "";
            Response.ContentType = "application/text";
            Response.Output.Write(csv);
            Response.Flush();
            Response.End();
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
            da = new SqlDataAdapter("select * from order_tbl o INNER JOIN order_item_tbl oi ON o.Order_Id = oi.Order_Id", con);
            da.Fill(ds);
            string s = Server.MapPath("~/sales_report.xml");
            ds.WriteXmlSchema(s);

            string path = Server.MapPath("~/admin/Sales.rpt");
            cr.Load(path);
            cr.SetDataSource(ds.Tables[0]);
            cr.Refresh();
            CrystalReportViewer1.ReportSource = cr;
            cr.ExportToHttpResponse(ExportFormatType.PortableDocFormat,
            Response, true, "Sales");
        }
    }
}

namespace QuickBite
{
    public class sales_reports : QuickBite.admin.sales_reports
    {
    }
}
