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
    public partial class food_details : System.Web.UI.Page
    {
        QuiteBite_bl cs;
        SqlConnection con;
        SqlDataAdapter da;
        DataSet ds;
        string uid;

        protected void Page_Load(object sender, EventArgs e)
        {
            startcon();
            if (Session["unm"] != null)
            {
                da = new SqlDataAdapter("select * from reg_tbl where email='" + Session["unm"] + "'", con);
                ds = new DataSet();
                da.Fill(ds);
                uid = ds.Tables[0].Rows[0][0].ToString();
                lblCartCount.Text = cs.get_cart_count(Convert.ToInt32(uid)).ToString();
            }

            if (!IsPostBack)
            {
                if (Request.QueryString["id"] == null)
                {
                    Response.Redirect("menu.aspx");
                    return;
                }
                filldatalist();
            }
        }

        void startcon()
        {
            cs = new QuiteBite_bl();
            con = cs.getcon();
        }

        void filldatalist()
        {
            startcon();
            int fid = Convert.ToInt32(Request.QueryString["id"]);
            ViewState["fid"] = fid;
            ds = cs.select_food_byid(fid);
            if (ds.Tables[0].Rows.Count > 0)
            {
                imgFood.ImageUrl = ds.Tables[0].Rows[0]["Food_Img"].ToString();
                lblFoodName.Text = ds.Tables[0].Rows[0]["Food_Name"].ToString();
                lblCategory.Text = ds.Tables[0].Rows[0]["Cat_Name"].ToString();
                lblPrice.Text = ds.Tables[0].Rows[0]["Food_Price"].ToString();
                lblDesc.Text = ds.Tables[0].Rows[0]["Food_Desc"].ToString();
                lblPrepTime.Text = ds.Tables[0].Rows[0]["Food_PrepTime"].ToString();
                lblStock.Text = ds.Tables[0].Rows[0]["Food_Stock"].ToString();
                lblIngredients.Text = ds.Tables[0].Rows[0]["Food_Ingredients"].ToString();
                string avail = ds.Tables[0].Rows[0]["Food_Available"].ToString();
                lblStatus.Text = avail;
                if (avail != "Available")
                {
                    lblStatus.CssClass = "badge bg-danger";
                    btnAddToCart.Enabled = false;
                    btnAddToCart.Text = "Sold Out";
                }

                int cid = Convert.ToInt32(ds.Tables[0].Rows[0]["Cat_Id"]);
                DataSet dsRel = cs.select_related_foods(cid, fid);
                DataListRelated.DataSource = dsRel;
                DataListRelated.DataBind();
            }
        }

        protected void btnAddToCart_Click(object sender, EventArgs e)
        {
            if (Session["unm"] == null)
            {
                Response.Redirect("../login.aspx");
            }
            else
            {
                startcon();
                int fid = Convert.ToInt32(ViewState["fid"]);
                int qty = 1;
                if (txtQty.Text != "")
                {
                    qty = Convert.ToInt32(txtQty.Text);
                }
                if (qty <= 0)
                {
                    qty = 1;
                }
                cs.addtocart(Convert.ToInt32(uid), fid, qty);
                Response.Redirect("cart.aspx");
            }
        }

        protected void DataListRelated_ItemCommand(object source, DataListCommandEventArgs e)
        {
            if (e.CommandName == "cmd_vdl")
            {
                Response.Redirect("food-details.aspx?id=" + e.CommandArgument);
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
