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
    public partial class cart : System.Web.UI.Page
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
                startcon();
                da = new SqlDataAdapter("select * from reg_tbl where email='" + Session["unm"] + "'", con);
                ds = new DataSet();
                da.Fill(ds);
                uid = ds.Tables[0].Rows[0][0].ToString();
                nm = ds.Tables[0].Rows[0][1].ToString();
                lblNavName.Text = nm;

                if (!IsPostBack)
                {
                    fillcartgrid();
                }
            }
            else
            {
                Response.Redirect("../login.aspx");
            }
        }

        void startcon()
        {
            cs = new QuiteBite_bl();
            con = cs.getcon();
        }

        void fillcartgrid()
        {
            startcon();
            ds = cs.select_cart(Convert.ToInt32(uid));
            GridView1.DataSource = ds;
            GridView1.DataBind();

            decimal subtotal = 0;
            int totalQty = 0;
            for (int i = 0; i < ds.Tables[0].Rows.Count; i++)
            {
                decimal price = Convert.ToDecimal(ds.Tables[0].Rows[i]["Food_Price"]);
                int qty = Convert.ToInt32(ds.Tables[0].Rows[i]["Cart_Qty"]);
                subtotal = subtotal + (price * qty);
                totalQty = totalQty + qty;
            }
            decimal tax = subtotal * Convert.ToDecimal(0.05);
            decimal grandTotal = subtotal + tax;

            lblSubtotal.Text = subtotal.ToString("0.00");
            lblTax.Text = tax.ToString("0.00");
            lblGrandTotal.Text = grandTotal.ToString("0.00");
            lblCartCount.Text = totalQty.ToString();
        }

        protected void GridView1_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            startcon();
            int cartId = Convert.ToInt32(e.CommandArgument);

            if (e.CommandName == "UpdateQty")
            {
                GridViewRow row = ((Button)e.CommandSource).NamingContainer as GridViewRow;
                TextBox txtQty = row.FindControl("txtUpdateQty") as TextBox;
                if (txtQty.Text != "")
                {
                    int newQty = Convert.ToInt32(txtQty.Text);
                    if (newQty > 0)
                    {
                        cs.update_cart_qty(cartId, newQty);
                        fillcartgrid();
                    }
                }
            }
            else if (e.CommandName == "RemoveItem")
            {
                cs.delete_cart_item(cartId);
                fillcartgrid();
            }
        }

        protected void btnClearCart_Click(object sender, EventArgs e)
        {
            startcon();
            cs.clear_cart(Convert.ToInt32(uid));
            fillcartgrid();
        }

        protected void Button1_Click(object sender, EventArgs e)
        {
            startcon();
            ds = cs.select_cart(Convert.ToInt32(uid));
            if (ds.Tables[0].Rows.Count > 0)
            {
                Response.Redirect("checkout.aspx");
            }
            else
            {
                lblmsg.Text = "Your cart is empty!";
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
