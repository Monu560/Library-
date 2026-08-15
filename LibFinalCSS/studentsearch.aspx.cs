using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;
using System.Data;

namespace LibFinalCSS
{
    public partial class studentsearchaspx : System.Web.UI.Page
    {
        SqlConnection con;
        SqlCommand cmd;
        SqlDataAdapter da;
        protected void Page_Load(object sender, EventArgs e)
        {
            con = new SqlConnection("Data Source=DESKTOP-RBL2OR4;Initial Catalog=FinalLibrary;Integrated Security=True;");
            con.Open();
        }

        protected void Button1_Click(object sender, EventArgs e)
        {
            string s;
            DataSet ds;

            s= "select * from student where studentid='"+TextBox1.Text+"'";
            da = new SqlDataAdapter(s, con);
            ds = new DataSet();
            da.Fill(ds);

            if (ds.Tables[0].Rows.Count==0)
            {
                Response.Write("<script>alert('Student Not Found')</script");

                TextBox1.Text = "";
                Label1.Text = "";
                Label2.Text = "";
                Label3.Text = "";
                Label4.Text = "";
                Label5.Text = "";
                Label6.Text = "";
                TextBox1.Focus();
            }
            else
            {
                Label1.Text = ds.Tables[0].Rows[0][0].ToString();
                Label2.Text = ds.Tables[0].Rows[0][1].ToString();
                Label3.Text = ds.Tables[0].Rows[0][2].ToString();
                Label4.Text = ds.Tables[0].Rows[0][3].ToString();
                Label5.Text = ds.Tables[0].Rows[0][4].ToString();
                Label6.Text = ds.Tables[0].Rows[0][5].ToString();
            }
        }

        protected void Button2_Click(object sender, EventArgs e)
        {
            string s;

            if(TextBox1.Text=="")
            {
                Response.Write("<script>alert('Empty Box') </script>");

            }
            else
            {
                s = "delete from student where studentid='" + TextBox1.Text + "'";
                cmd = new SqlCommand(s, con);
                cmd.ExecuteNonQuery();

                TextBox1.Text = "";
                Label1.Text = "";
                Label2.Text = "";
                Label3.Text = "";
                Label4.Text = "";
                Label5.Text = "";
                Label6.Text = "";
                TextBox1.Focus();

                Response.Write("<script>alert('Deleted Sucsessfully') </script>");

            }
        }
    }
}