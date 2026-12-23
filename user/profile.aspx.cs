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
    public partial class profile : System.Web.UI.Page
    {
        QuiteBite_bl cs;
        SqlConnection con;
        SqlDataAdapter da;
        DataSet ds;
        string uid;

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

                if (!IsPostBack)
                {
                    filltext();
                }
            }
        }

        void startcon()
        {
            cs = new QuiteBite_bl();
            con = cs.getcon();
        }

        void filltext()
        {
            startcon();
            ds = cs.selectbyid(Convert.ToInt32(uid));
            if (ds.Tables[0].Rows.Count > 0)
            {
                lblSideName.Text = ds.Tables[0].Rows[0]["full_name"].ToString();
                lblSideEmail.Text = ds.Tables[0].Rows[0]["email"].ToString();
                lblSideRole.Text = ds.Tables[0].Rows[0]["role"].ToString();
                lblSideStatus.Text = ds.Tables[0].Rows[0]["status"].ToString();

                txtName.Text = ds.Tables[0].Rows[0]["full_name"].ToString();
                txtEmail.Text = ds.Tables[0].Rows[0]["email"].ToString();
                txtMobile.Text = ds.Tables[0].Rows[0]["mobile"].ToString();
                txtStudentId.Text = ds.Tables[0].Rows[0]["studentId"].ToString();
                txtCollege.Text = ds.Tables[0].Rows[0]["collage"].ToString();
            }
            lblCartCount.Text = cs.get_cart_count(Convert.ToInt32(uid)).ToString();
            lblTotalOrders.Text = cs.select_orders_by_user(Convert.ToInt32(uid), "all").Tables[0].Rows.Count.ToString() + " Orders";
        }

        protected void btnUpdateProfile_Click(object sender, EventArgs e)
        {
            startcon();
            cs.update_user_profile(Convert.ToInt32(uid), txtName.Text.Trim(), txtMobile.Text.Trim(), txtStudentId.Text.Trim(), txtCollege.Text.Trim());
            lblmsg.ForeColor = System.Drawing.Color.Green;
            lblmsg.Text = "Profile Updated Successfully!";
            filltext();
        }

        protected void btnChangePwd_Click(object sender, EventArgs e)
        {
            if (txtNewPwd.Text.Trim() == "" || txtNewPwd.Text != txtConfirmPwd.Text)
            {
                lblPwdMsg.ForeColor = System.Drawing.Color.Red;
                lblPwdMsg.Text = "Passwords do not match!";
                return;
            }
            startcon();
            cs.update_user_password(Convert.ToInt32(uid), txtNewPwd.Text.Trim());
            txtNewPwd.Text = "";
            txtConfirmPwd.Text = "";
            lblPwdMsg.ForeColor = System.Drawing.Color.Green;
            lblPwdMsg.Text = "Password Updated!";
        }

        protected void lnkLogout_Click(object sender, EventArgs e)
        {
            Session.Clear();
            Session.Abandon();
            Response.Redirect("../login.aspx");
        }
    }
}
