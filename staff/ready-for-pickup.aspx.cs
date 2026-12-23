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
    public partial class ready_for_pickup : Page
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
            ds = cs.select_orders("", "Ready for Pickup");
            GridView1.DataSource = ds;
            GridView1.DataBind();
            lblReadyCount.Text = ds.Tables[0].Rows.Count + " Orders Ready";
        }

        protected void btnVerify_Click(object sender, EventArgs e)
        {
            startcon();
            string tok = txtToken.Text.Trim().ToUpper();
            if (tok == "")
            {
                lblVerifyMsg.ForeColor = System.Drawing.Color.Red;
                lblVerifyMsg.Text = "Please enter a token number.";
                PanelVerified.Visible = false;
                return;
            }

            ds = cs.select_order_by_token(tok);
            if (ds.Tables[0].Rows.Count > 0)
            {
                ViewState["verifyOid"] = ds.Tables[0].Rows[0]["Order_Id"].ToString();
                lblVOrderNo.Text = ds.Tables[0].Rows[0]["Order_No"].ToString();
                lblVCustName.Text = ds.Tables[0].Rows[0]["Cust_Name"].ToString();
                lblVTotal.Text = ds.Tables[0].Rows[0]["Total_Amount"].ToString();
                lblVStatus.Text = ds.Tables[0].Rows[0]["Order_Status"].ToString();
                lblVerifyMsg.Text = "";
                PanelVerified.Visible = true;
            }
            else
            {
                lblVerifyMsg.ForeColor = System.Drawing.Color.Red;
                lblVerifyMsg.Text = "Token not found!";
                PanelVerified.Visible = false;
            }
        }

        protected void btnHandoverVerified_Click(object sender, EventArgs e)
        {
            if (ViewState["verifyOid"] != null)
            {
                startcon();
                int oid = Convert.ToInt32(ViewState["verifyOid"]);
                cs.update_order_status(oid, "Completed");
                PanelVerified.Visible = false;
                txtToken.Text = "";
                lblVerifyMsg.ForeColor = System.Drawing.Color.Green;
                lblVerifyMsg.Text = "Order handed over and marked Completed!";
                fillgrid();
            }
        }

        protected void GridView1_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            if (e.CommandName == "cmd_handover")
            {
                startcon();
                int oid = Convert.ToInt32(e.CommandArgument);
                cs.update_order_status(oid, "Completed");
                fillgrid();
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
