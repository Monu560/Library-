using System;
using System.Collections.Generic;
using System.Data.SqlClient;
using System.Drawing;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;
using System.Data;

namespace LibFinalCSS
{
	public partial class allrequest1 : System.Web.UI.Page
	{
        SqlConnection con;
        SqlDataAdapter da;
        SqlCommand cmd;
        protected void Page_Load(object sender, EventArgs e)
		{
            con = new SqlConnection("Data Source=DESKTOP-RBL2OR4;Initial Catalog=FinalLibrary;Integrated Security=True;");
            con.Open();

            string s;
            DataSet ds;

            s = "select * from request where studentid='" + Session["studentid"] + "'";
            da = new SqlDataAdapter(s, con);
            ds = new DataSet();
            da.Fill(ds);

            GridView1.DataSource = ds;
            GridView1.DataBind();
        }


        protected void Button1_Click(object sender, EventArgs e)
        {
            string s;

            if(TextBox1.Text=="")
            {
                Response.Write("<script>alert('Empty Box') </script>");
            }
            else
            {
                s = "delete from request where studentid='" + TextBox1.Text + "'";
                cmd = new SqlCommand(s, con);
                cmd.ExecuteNonQuery();

                Response.Write("<script>alert('Delete Sucsessfully') </script>");
                TextBox1.Text = "";
            }
        }
    }
}