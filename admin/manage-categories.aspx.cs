using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.IO;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace QuickBite
{
    public partial class manage_categories : System.Web.UI.Page
    {
        QuiteBite_bl cs;
        SqlConnection con;
        SqlDataAdapter da;
        DataSet ds;
        string path, fnm, nm;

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
            ds = cs.select_categories_search(txtSearch.Text.Trim());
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
            ds = cs.select_category_byid(Convert.ToInt32(ViewState["catid"]));
            if (ds.Tables[0].Rows.Count > 0)
            {
                txtnm.Text = ds.Tables[0].Rows[0]["Cat_Name"].ToString();
                txtdsc.Text = ds.Tables[0].Rows[0]["Cat_Desc"].ToString();
                txticon.Text = ds.Tables[0].Rows[0]["Cat_Icon"].ToString();
                ViewState["oldimg"] = ds.Tables[0].Rows[0]["Cat_Img"].ToString();
            }
        }

        void clear()
        {
            txtnm.Text = "";
            txtdsc.Text = "";
            txticon.Text = "bi-tag-fill";
            ViewState["catid"] = null;
            ViewState["oldimg"] = null;
            Button1.Text = "Add Category";
            lblFormTitle.Text = "Add New Category";
        }

        protected void Button1_Click(object sender, EventArgs e)
        {
            startcon();
            if (txtnm.Text.Trim() == "")
            {
                lblmsg.ForeColor = System.Drawing.Color.Red;
                lblmsg.Text = "Please enter category name.";
                return;
            }

            imageupload();

            if (Button1.Text == "Add Category")
            {
                cs.insert_category(txtnm.Text.Trim(), txtdsc.Text.Trim(), txticon.Text.Trim(), fnm);
                lblmsg.ForeColor = System.Drawing.Color.Green;
                lblmsg.Text = "Category Added Successfully!";
            }
            else
            {
                int id = Convert.ToInt32(ViewState["catid"]);
                cs.update_category(id, txtnm.Text.Trim(), txtdsc.Text.Trim(), txticon.Text.Trim(), fnm);
                lblmsg.ForeColor = System.Drawing.Color.Green;
                lblmsg.Text = "Category Updated Successfully!";
            }

            clear();
            fillgrid();
        }

        protected void GridView1_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            if (e.CommandName == "cmd_edit")
            {
                int id = Convert.ToInt32(e.CommandArgument);
                ViewState["catid"] = id;
                Button1.Text = "Update Category";
                lblFormTitle.Text = "Edit Category";
                filltext();
            }
            else if (e.CommandName == "cmd_del")
            {
                startcon();
                int id = Convert.ToInt32(e.CommandArgument);
                cs.delete_category(id);
                lblmsg.ForeColor = System.Drawing.Color.Green;
                lblmsg.Text = "Category Deleted!";
                fillgrid();
            }
        }

        protected void btnSearch_Click(object sender, EventArgs e)
        {
            fillgrid();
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
    public class manage_categories : QuickBite.manage_categories
    {
    }
}
