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
    public partial class manage_users : System.Web.UI.Page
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
            ds = cs.select_users(txtSearch.Text.Trim(), ddlStatusFilter.SelectedValue);
            GridView1.DataSource = ds;
            GridView1.DataBind();
            lblUserCount.Text = ds.Tables[0].Rows.Count + " Registered Accounts";
        }

        protected void btnAddUser_Click(object sender, EventArgs e)
        {
            startcon();
            string eml = txtEmail.Text.Trim();
            if (txtName.Text.Trim() == "" || eml == "" || txtPwd.Text.Trim() == "")
            {
                lblmsg.ForeColor = System.Drawing.Color.Red;
                lblmsg.Text = "Please enter Name, Email, and Password.";
                return;
            }

            int exists = cs.checkemail(eml);
            if (exists == 0)
            {
                cs.insert_reg(txtName.Text.Trim(), eml, txtMobile.Text.Trim(), txtStudentId.Text.Trim(), txtCollege.Text.Trim(), txtPwd.Text.Trim(), ddlRole.SelectedValue, ddlStatus.SelectedValue);
                lblmsg.ForeColor = System.Drawing.Color.Green;
                lblmsg.Text = "Account Created Successfully!";
                txtName.Text = "";
                txtEmail.Text = "";
                txtMobile.Text = "";
                txtStudentId.Text = "";
                txtPwd.Text = "";
                fillgrid();
            }
            else
            {
                lblmsg.ForeColor = System.Drawing.Color.Red;
                lblmsg.Text = "Email already registered!";
            }
        }

        protected void btnFilter_Click(object sender, EventArgs e)
        {
            fillgrid();
        }

        protected void GridView1_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            startcon();
            int id = Convert.ToInt32(e.CommandArgument);

            if (e.CommandName == "cmd_toggle")
            {
                ds = cs.selectbyid(id);
                if (ds.Tables[0].Rows.Count > 0)
                {
                    string cur = ds.Tables[0].Rows[0]["status"].ToString();
                    string next = "Active";
                    if (cur == "Active")
                    {
                        next = "Inactive";
                    }
                    cs.update_user_status(id, next);
                    fillgrid();
                }
            }
            else if (e.CommandName == "cmd_del")
            {
                cs.delete_user(id);
                lblmsg.ForeColor = System.Drawing.Color.Green;
                lblmsg.Text = "User Deleted!";
                fillgrid();
            }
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

            da = new SqlDataAdapter("select * from reg_tbl", con);
            ds = new DataSet();
            da.Fill(ds);

            string path = Server.MapPath("~/admin/Users_Information.rpt");
           // string path = Server.MapPath("~/admin/Users_Info.rpt");
            cr.Load(path);
            cr.SetDataSource(ds.Tables[0]);

            CrystalReportViewer1.ReportSource = cr;
            CrystalReportViewer1.RefreshReport();

            cr.ExportToHttpResponse(ExportFormatType.PortableDocFormat,
                Response, true, "users");

        }
    }
}

namespace QuickBite
{
    public class manage_users : QuickBite.admin.manage_users
    {
    }
}
