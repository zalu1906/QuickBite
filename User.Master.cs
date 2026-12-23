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
    public partial class User : System.Web.UI.MasterPage
    {
        QuiteBite_bl cs;
        SqlConnection con;
        SqlDataAdapter da;
        DataSet ds;
        string uid, nm;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["unm"] != null)
            {
                cs = new QuiteBite_bl();
                con = cs.getcon();
                da = new SqlDataAdapter("select * from reg_tbl where email='" + Session["unm"] + "'", con);
                ds = new DataSet();
                da.Fill(ds);
                if (ds.Tables[0].Rows.Count > 0)
                {
                    uid = ds.Tables[0].Rows[0][0].ToString();
                    nm = ds.Tables[0].Rows[0][1].ToString();
                    lblCartCount.Text = cs.get_cart_count(Convert.ToInt32(uid)).ToString();
                    lblTopUser.Text = "Welcome " + nm;
                }
            }
            else
            {
                lblCartCount.Text = "0";
                lblTopUser.Text = "";
            }
        }
    }
}
