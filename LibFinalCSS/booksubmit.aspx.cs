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
    public partial class booksubmit : System.Web.UI.Page
    {
        SqlConnection con;
        SqlDataAdapter da;
        SqlCommand cmd;
        protected void Page_Load(object sender, EventArgs e)
        {
            con = new SqlConnection("Data Source=DESKTOP-RBL2OR4;Initial Catalog=FinalLibrary;Integrated Security=True;");
            con.Open();

        }

        protected void Button2_Click(object sender, EventArgs e)
        {
            string s;
            DataSet ds;

            s = "select * from issue where bookid='" + TextBox1.Text + "'";
            da = new SqlDataAdapter(s, con);
            ds = new DataSet();
            da.Fill(ds);

            if (ds.Tables[0].Rows.Count==0)
            {
                Response.Write("<script>alert('Book Not Found') </script>");

                TextBox1.Text = "";
                Label1.Text = "";
                Label2.Text = "";
                Label3.Text = "";
                Label4.Text = "";
                TextBox1.Focus();
            }
            else
            {
                Label1.Text = ds.Tables[0].Rows[0][0].ToString();
                Label2.Text = ds.Tables[0].Rows[0][1].ToString();
                Label3.Text = ds.Tables[0].Rows[0][2].ToString();
                Label4.Text = ds.Tables[0].Rows[0][3].ToString();
            }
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
                s = "delete from issue where bookid='" + TextBox1.Text + "'";
                cmd= new SqlCommand(s, con);
                cmd.ExecuteNonQuery();

                Response.Write("<script>alert('Submit Sucsessfully') </script>");


                TextBox1.Text = "";
                Label1.Text = "";
                Label2.Text = "";
                Label3.Text = "";
                Label4.Text = "";
                TextBox1.Focus();
            }
        }

        protected void LinkButton1_Click(object sender, EventArgs e)
        {
            if(TextBox1.Text=="")
            {
                Response.Write("<script>alert('Empty Box') </script>");
            }
            else
            {
                Response.Redirect("detailbook.aspx?a=" + Label1.Text + "");
            }
        }

        protected void LinkButton2_Click(object sender, EventArgs e)
        {
            if(TextBox1.Text=="")
            {
                Response.Write("<script>alert('Empty Box') </script>");
            }
            else
            {
                Response.Redirect("detailstudent.aspx?b=" + Label2.Text + "");
            }
        }
    }
}