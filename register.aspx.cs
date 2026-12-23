using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace QuickBite
{
    public partial class register : System.Web.UI.Page
    {
        QuiteBite_bl cs;
        int i;

        protected void Page_Load(object sender, EventArgs e)
        {
            startcon();
        }

        void startcon()
        {
            cs = new QuiteBite_bl();
            cs.getcon();
        }

        void clear()
        {
            regName.Text = "";
            regEmail.Text = "";
            regPhone.Text = "";
            regStudentId.Text = "";
            regCollege.Text = "";
            regPwd.Text = "";
        }

        protected void btnRegister_Click(object sender, EventArgs e)
        {
            if (btnRegister.Text == "Register")
            {
                startcon();

                i = cs.checkemail(regEmail.Text.Trim());

                if (i == 0)
                {
                    cs.insert_reg(regName.Text.Trim(), regEmail.Text.Trim(), regPhone.Text.Trim(),
                                   regStudentId.Text.Trim(), regCollege.Text.Trim(),
                                   regPwd.Text.Trim(), ddlRegRole.SelectedValue, "Active");

                    clear();
                    Response.Redirect("login.aspx?msg=registered");
                }
                else
                {
                    lblmsg.Text = "Email Already Registered!";
                }
            }
        }
    }
}
