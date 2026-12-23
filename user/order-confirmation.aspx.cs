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
    public partial class order_confirmation : System.Web.UI.Page
    {
        QuiteBite_bl cs;
        SqlConnection con;
        DataSet ds;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["unm"] == null || Request.QueryString["id"] == null)
            {
                Response.Redirect("my-orders.aspx");
                return;
            }

            startcon();
            if (!IsPostBack)
            {
                fillorder();
            }
        }

        void startcon()
        {
            cs = new QuiteBite_bl();
            con = cs.getcon();
        }

        void fillorder()
        {
            startcon();
            int oid = Convert.ToInt32(Request.QueryString["id"]);
            ds = cs.select_order_byid(oid);
            if (ds.Tables[0].Rows.Count > 0)
            {
                lblToken.Text = ds.Tables[0].Rows[0]["Token_No"].ToString();
                lblOrderNo.Text = ds.Tables[0].Rows[0]["Order_No"].ToString();
                lblStatus.Text = ds.Tables[0].Rows[0]["Order_Status"].ToString();
                lblPickupDate.Text = ds.Tables[0].Rows[0]["Pickup_Date"].ToString();
                lblPickupSlot.Text = ds.Tables[0].Rows[0]["Pickup_Slot"].ToString();
                lblSubtotal.Text = ds.Tables[0].Rows[0]["Subtotal"].ToString();
                lblTax.Text = ds.Tables[0].Rows[0]["Tax"].ToString();
                lblTotal.Text = ds.Tables[0].Rows[0]["Total_Amount"].ToString();
                lblPayment.Text = ds.Tables[0].Rows[0]["Payment_Mode"].ToString();
                lblCustName.Text = ds.Tables[0].Rows[0]["Cust_Name"].ToString();
                lblCustEmail.Text = ds.Tables[0].Rows[0]["Cust_Email"].ToString();
                lblCustPhone.Text = ds.Tables[0].Rows[0]["Cust_Phone"].ToString();

                DataSet dsItems = cs.select_order_items(oid);
                GridView1.DataSource = dsItems;
                GridView1.DataBind();
            }
        }
    }
}
