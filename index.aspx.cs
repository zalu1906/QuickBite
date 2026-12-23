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
    public partial class index : System.Web.UI.Page
    {
        QuiteBite_bl cs;
        SqlConnection con;
        SqlDataAdapter da;
        DataSet ds;
        string uid;

        protected void Page_Load(object sender, EventArgs e)
        {
            startcon();
            if (!IsPostBack)
            {
                fillcategories();
                filldatalist();
            }
        }

        void startcon()
        {
            cs = new QuiteBite_bl();
            con = cs.getcon();
        }

        void fillcategories()
        {
            startcon();
            ds = cs.select_categories();
            DataList1.DataSource = ds;
            DataList1.DataBind();
        }

        void filldatalist()
        {
            startcon();
            ds = cs.select_popular_foods();
            DataList2.DataSource = ds;
            DataList2.DataBind();
        }

        protected void DataList2_ItemCommand(object source, DataListCommandEventArgs e)
        {
            if (e.CommandName == "cmd_vdl")
            {
                int id = Convert.ToInt32(e.CommandArgument);
                ViewState["id"] = id;
                Response.Redirect("user/food-details.aspx?id=" + id);
            }
            else if (e.CommandName == "cmd_addc")
            {
                if (Session["unm"] == null)
                {
                    Response.Redirect("login.aspx");
                }
                else
                {
                    startcon();
                    da = new SqlDataAdapter("select * from reg_tbl where email='" + Session["unm"] + "'", con);
                    ds = new DataSet();
                    da.Fill(ds);
                    uid = ds.Tables[0].Rows[0][0].ToString();

                    int id = Convert.ToInt32(e.CommandArgument);
                    ViewState["id"] = id;
                    int quant = 1;
                    cs.addtocart(Convert.ToInt32(uid), Convert.ToInt32(ViewState["id"]), quant);
                    Response.Redirect("user/cart.aspx?id=" + id);
                }
            }
        }
    }
}
