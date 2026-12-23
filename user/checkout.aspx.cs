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
    public partial class checkout : System.Web.UI.Page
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
                    fillcartgrid();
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
                txtName.Text = ds.Tables[0].Rows[0]["full_name"].ToString();
                txtEmail.Text = ds.Tables[0].Rows[0]["email"].ToString();
                txtPhone.Text = ds.Tables[0].Rows[0]["mobile"].ToString();
                txtStudentId.Text = ds.Tables[0].Rows[0]["studentId"].ToString();
            }
        }

        void fillcartgrid()
        {
            startcon();
            ds = cs.select_cart(Convert.ToInt32(uid));
            if (ds.Tables[0].Rows.Count == 0)
            {
                Response.Redirect("cart.aspx");
                return;
            }
            GridView1.DataSource = ds;
            GridView1.DataBind();

            decimal subtotal = 0;
            for (int i = 0; i < ds.Tables[0].Rows.Count; i++)
            {
                decimal price = Convert.ToDecimal(ds.Tables[0].Rows[i]["Food_Price"]);
                int qty = Convert.ToInt32(ds.Tables[0].Rows[i]["Cart_Qty"]);
                subtotal = subtotal + (price * qty);
            }
            decimal tax = subtotal * Convert.ToDecimal(0.05);
            decimal total = subtotal + tax;

            lblSubtotal.Text = subtotal.ToString("0.00");
            lblTax.Text = tax.ToString("0.00");
            lblTotal.Text = total.ToString("0.00");
        }

        protected void btnPlaceOrder_Click(object sender, EventArgs e)
        {
            startcon();
            ds = cs.select_cart(Convert.ToInt32(uid));

            if (ds.Tables[0].Rows.Count == 0)
            {
                lblmsg.Text = "Your cart is empty!";
                return;
            }

            decimal subtotal = 0;
            for (int i = 0; i < ds.Tables[0].Rows.Count; i++)
            {
                decimal price = Convert.ToDecimal(ds.Tables[0].Rows[i]["Food_Price"]);
                int qty = Convert.ToInt32(ds.Tables[0].Rows[i]["Cart_Qty"]);
                subtotal = subtotal + (price * qty);
            }
            decimal tax = subtotal * Convert.ToDecimal(0.05);
            decimal total = subtotal + tax;

            int nextNum = cs.get_next_order_number();
            string orderNo = "QB-" + (1000 + nextNum).ToString();
            string tokenNo = "TK-" + nextNum.ToString("00");

            int newOrderId = cs.insert_order(
                orderNo, tokenNo, Convert.ToInt32(uid),
                txtName.Text.Trim(), txtEmail.Text.Trim(), txtPhone.Text.Trim(), txtStudentId.Text.Trim(),
                ddlDate.SelectedValue, ddlSlot.SelectedValue, ddlPayment.SelectedValue, txtNotes.Text.Trim(),
                subtotal, tax, total, "Pending"
            );

            for (int i = 0; i < ds.Tables[0].Rows.Count; i++)
            {
                int fid = Convert.ToInt32(ds.Tables[0].Rows[i]["Food_Id"]);
                string fname = ds.Tables[0].Rows[i]["Food_Name"].ToString();
                string fimg = ds.Tables[0].Rows[i]["Food_Img"].ToString();
                decimal fprice = Convert.ToDecimal(ds.Tables[0].Rows[i]["Food_Price"]);
                int qty = Convert.ToInt32(ds.Tables[0].Rows[i]["Cart_Qty"]);
                decimal lineTotal = fprice * qty;

                cs.insert_order_item(newOrderId, fid, fname, fimg, fprice, qty, lineTotal);
                cs.reduce_food_stock(fid, qty);
            }

            cs.clear_cart(Convert.ToInt32(uid));
            Response.Redirect("order-confirmation.aspx?id=" + newOrderId);
        }

        protected void lnkLogout_Click(object sender, EventArgs e)
        {
            Session.Clear();
            Session.Abandon();
            Response.Redirect("../login.aspx");
        }
    }
}
