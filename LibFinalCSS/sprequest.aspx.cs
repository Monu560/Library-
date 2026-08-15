using System;
using System.Collections.Generic;
using System.Data.SqlClient;
using System.Drawing;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Data.SqlClient;

namespace LibFinalCSS
{
    public partial class sprequest : System.Web.UI.Page
    {
        SqlConnection con;
        SqlDataAdapter da;
        protected void Page_Load(object sender, EventArgs e)
        {
            con = new SqlConnection("Data Source=DESKTOP-RBL2OR4;Initial Catalog=FinalLibrary;Integrated Security=True;");
            con.Open();

            string s;
            DataSet ds;

            s = "select * from request";
            da = new SqlDataAdapter(s, con);
            ds = new DataSet();
            da.Fill(ds);

            GridView1.DataSource = ds;
            GridView1.DataBind();
        }

        protected void Button1_Click1(object sender, EventArgs e)
        {
            if(TextBox1.Text=="")
            {
                Response.Write("<script>alert('Empty Box') </script>");

            }
            else
            {
                Response.Redirect("aprovedetail.aspx?a=" + TextBox1.Text + "");
            }
        }
    }
}