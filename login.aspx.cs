using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace QuickBite
{
    public partial class login : System.Web.UI.Page
    {
        QuiteBite_bl cs = new QuiteBite_bl();
        SqlConnection con;
        SqlCommand cmd;
        int i;

        protected void Page_Load(object sender, EventArgs e)
        {
            startcon();
            if (!IsPostBack)
            {
                if (Request.QueryString["msg"] == "registered")
                {
                    lblmsg.ForeColor = System.Drawing.Color.Green;
                    lblmsg.Text = "Registration successful! You can now login.";
                }
            }
        }

        void startcon()
        {
            cs = new QuiteBite_bl();
            con = cs.getcon();
        }

        protected void Button1_Click(object sender, EventArgs e)
        {
            if (txtunm.Text != "" && txtpwd.Text != "" && ddlRole.SelectedValue != "")
            {
                con = new SqlConnection();
                con = cs.getcon();
                cmd = new SqlCommand("select count(*) from reg_tbl where email='" + txtunm.Text.Trim() + "' AND password='" + txtpwd.Text.Trim() + "' AND role='" + ddlRole.SelectedValue + "' AND status='Active'", con);
                i = Convert.ToInt16(cmd.ExecuteScalar());

                if (i > 0)
                {
                    Session["unm"] = txtunm.Text.Trim();
                    Session["role"] = ddlRole.SelectedValue;

                    if (ddlRole.SelectedValue == "user")
                    {
                        Response.Redirect("~/user/dashboard.aspx");
                    }
                    else if (ddlRole.SelectedValue == "admin")
                    {
                        Response.Redirect("~/admin/dashboard.aspx");
                    }
                    else if (ddlRole.SelectedValue == "staff")
                    {
                        Response.Redirect("~/staff/dashboard.aspx");
                    }
                }
                else
                {
                    lblmsg.ForeColor = System.Drawing.Color.Red;
                    lblmsg.Text = "Invalid Username, Password, Role Or Account Pending";
                }
            }
            else
            {
                lblmsg.ForeColor = System.Drawing.Color.Red;
                lblmsg.Text = "Please Enter Username, Password And Select Role";
            }
        }
    }
}
