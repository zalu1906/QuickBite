using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.IO;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
// report namespace
using CrystalDecisions.CrystalReports.Engine;
using CrystalDecisions.Shared;

namespace QuickBite
{
    public partial class manage_food : System.Web.UI.Page
    {
        QuiteBite_bl cs;
        SqlConnection con;
        SqlDataAdapter da;
        DataSet ds;
        string path, fnm, nm;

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
                    fillcombo();
                    fillgrid();
                }
            }
        }

        void startcon()
        {
            cs = new QuiteBite_bl();
            con = cs.getcon();
        }

        void fillcombo()
        {
            startcon();
            da = new SqlDataAdapter("select * from cat_tbl order by Cat_Id asc", con);
            ds = new DataSet();
            da.Fill(ds);

            drpcat.Items.Clear();
            drpcat.Items.Add(new ListItem("-- Select Category --", "0"));

            ddlFilterCat.Items.Clear();
            ddlFilterCat.Items.Add(new ListItem("All Categories", "0"));

            for (int i = 0; i < ds.Tables[0].Rows.Count; i++)
            {
                string cid = ds.Tables[0].Rows[i]["Cat_Id"].ToString();
                string cname = ds.Tables[0].Rows[i]["Cat_Name"].ToString();
                drpcat.Items.Add(new ListItem(cname, cid));
                ddlFilterCat.Items.Add(new ListItem(cname, cid));
            }
        }

        void fillgrid()
        {
            startcon();
            int cid = 0;
            if (ddlFilterCat.SelectedValue != null)
            {
                cid = Convert.ToInt32(ddlFilterCat.SelectedValue);
            }
            ds = cs.select_foods_filter(txtSearch.Text.Trim(), cid, 0);
            GridView1.DataSource = ds;
            GridView1.DataBind();
        }

        void imageupload()
        {
            if (flpimg.HasFile)
            {
                path = Path.GetExtension(flpimg.FileName).ToLower();
                if (path == ".png" || path == ".jpg" || path == ".jpeg")
                {
                    fnm = "~/image/" + flpimg.FileName;
                    flpimg.SaveAs(Server.MapPath(fnm));
                }
                else
                {
                    fnm = "~/image/burger.jpg";
                    lblmsg.ForeColor = System.Drawing.Color.Red;
                    lblmsg.Text = "Please select .PNG or .JPG File";
                }
            }
            else
            {
                if (ViewState["oldimg"] != null)
                {
                    fnm = ViewState["oldimg"].ToString();
                }
                else
                {
                    fnm = "~/image/burger.jpg";
                }
            }
        }

        void filltext()
        {
            startcon();
            ds = cs.select_food_byid(Convert.ToInt32(ViewState["foodid"]));
            if (ds.Tables[0].Rows.Count > 0)
            {
                drpcat.SelectedValue = ds.Tables[0].Rows[0]["Cat_Id"].ToString();
                txtnm.Text = ds.Tables[0].Rows[0]["Food_Name"].ToString();
                txtdsc.Text = ds.Tables[0].Rows[0]["Food_Desc"].ToString();
                txtprc.Text = ds.Tables[0].Rows[0]["Food_Price"].ToString();
                txtstk.Text = ds.Tables[0].Rows[0]["Food_Stock"].ToString();
                txtprep.Text = ds.Tables[0].Rows[0]["Food_PrepTime"].ToString();
                txting.Text = ds.Tables[0].Rows[0]["Food_Ingredients"].ToString();
                txtbadge.Text = ds.Tables[0].Rows[0]["Food_Badge"].ToString();
                ddlAvail.SelectedValue = ds.Tables[0].Rows[0]["Food_Available"].ToString();
                ViewState["oldimg"] = ds.Tables[0].Rows[0]["Food_Img"].ToString();
            }
        }

        void clear()
        {
            drpcat.SelectedIndex = 0;
            txtnm.Text = "";
            txtprc.Text = "";
            txtstk.Text = "";
            txtprep.Text = "";
            txtbadge.Text = "";
            txting.Text = "";
            txtdsc.Text = "";
            ddlAvail.SelectedIndex = 0;
            ViewState["foodid"] = null;
            ViewState["oldimg"] = null;
            Button1.Text = "Add Product";
            lblFormTitle.Text = "Add New Vegetarian Dish";
        }

        protected void Button1_Click(object sender, EventArgs e)
        {
            startcon();

            if (drpcat.SelectedValue == "0" || txtnm.Text.Trim() == "" || txtprc.Text.Trim() == "")
            {
                lblmsg.ForeColor = System.Drawing.Color.Red;
                lblmsg.Text = "Please select category, enter dish name and price.";
                return;
            }

            imageupload();

            int cid = Convert.ToInt32(drpcat.SelectedValue);
            int prc = Convert.ToInt32(txtprc.Text.Trim());
            int stk = 20;
            if (txtstk.Text.Trim() != "")
            {
                stk = Convert.ToInt32(txtstk.Text.Trim());
            }

            if (Button1.Text == "Add Product")
            {
                cs.insert_food(cid, txtnm.Text.Trim(), txtdsc.Text.Trim(), prc, stk, txtprep.Text.Trim(), txting.Text.Trim(), txtbadge.Text.Trim(), fnm, ddlAvail.SelectedValue);
                lblmsg.ForeColor = System.Drawing.Color.Green;
                lblmsg.Text = "Dish Added Successfully!";
            }
            else
            {
                int id = Convert.ToInt32(ViewState["foodid"]);
                cs.update_food(id, cid, txtnm.Text.Trim(), txtdsc.Text.Trim(), prc, stk, txtprep.Text.Trim(), txting.Text.Trim(), txtbadge.Text.Trim(), fnm, ddlAvail.SelectedValue);
                lblmsg.ForeColor = System.Drawing.Color.Green;
                lblmsg.Text = "Dish Updated Successfully!";
            }

            clear();
            fillgrid();
        }

        protected void GridView1_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            startcon();
            int id = Convert.ToInt32(e.CommandArgument);

            if (e.CommandName == "cmd_edit")
            {
                ViewState["foodid"] = id;
                Button1.Text = "Update Product";
                lblFormTitle.Text = "Edit Dish";
                filltext();
            }
            else if (e.CommandName == "cmd_toggle")
            {
                ds = cs.select_food_byid(id);
                if (ds.Tables[0].Rows.Count > 0)
                {
                    string cur = ds.Tables[0].Rows[0]["Food_Available"].ToString();
                    string next = "Available";
                    if (cur == "Available")
                    {
                        next = "Sold Out";
                    }
                    cs.toggle_food_status(id, next);
                    fillgrid();
                }
            }
            else if (e.CommandName == "cmd_del")
            {
                cs.delete_food(id);
                lblmsg.ForeColor = System.Drawing.Color.Green;
                lblmsg.Text = "Dish Deleted!";
                fillgrid();
            }
        }

        protected void btnFilter_Click(object sender, EventArgs e)
        {
            fillgrid();
        }

        protected void btnFoodReport_Click(object sender, EventArgs e)
        {
            startcon();
            da = new SqlDataAdapter("SELECT * FROM cat_tbl c INNER JOIN food_tbl f ON c.Cat_Id = f.Cat_Id", con);
            da.Fill(ds);
            string s = Server.MapPath("~/food.xml");
            ds.WriteXmlSchema(s);

            string path = Server.MapPath("~/admin/Food_Report.rpt");
            cr.Load(path);
            cr.SetDataSource(ds.Tables[0]);
            cr.Refresh();
            CrystalReportViewer1.ReportSource = cr;
            cr.ExportToHttpResponse(ExportFormatType.PortableDocFormat,
            Response, true, "Food");

        }

        protected void btnCancel_Click(object sender, EventArgs e)
        {
            clear();
            lblmsg.Text = "";
        }

        protected void lnkLogout_Click(object sender, EventArgs e)
        {
            Session.Clear();
            Session.Abandon();
            Response.Redirect("../login.aspx");
        }
    }
}

namespace QuickBite.admin
{
    public class manage_food : QuickBite.manage_food
    {
    }
}
