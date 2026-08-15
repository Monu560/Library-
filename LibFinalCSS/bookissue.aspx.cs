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
    public partial class bookissue : System.Web.UI.Page
    {
        SqlConnection con;
        SqlDataAdapter da;
        SqlCommand cmd;

        protected void Page_Load(object sender, EventArgs e)
        {
            con = new SqlConnection("Data Source=DESKTOP-RBL2OR4;Initial Catalog=FinalLibrary;Integrated Security=True;");
            con.Open();

            Label1.Text = DateTime.Now.ToString();
            Label2.Text = DateTime.Now.AddDays(15).ToString();
        }

        protected void Button1_Click(object sender, EventArgs e)
        {
            string s;
            DataSet ds;

            s = "select * from student where studentid='" + TextBox2.Text + "'";
            da = new SqlDataAdapter(s, con);
            ds = new DataSet();
            da.Fill(ds);

            if (ds.Tables[0].Rows.Count==0)
            {
                Response.Write("<script>alert('Student Not Found') </script>");
            }
            else
            {
                s = "select * from book where bookid='" + TextBox1.Text + "'";
                da= new SqlDataAdapter (s, con);
                ds= new DataSet ();
                da.Fill(ds);

                if (ds.Tables[0].Rows.Count==0)
                {
                    Response.Write("<script>alert('Book Not Found') </script>");

                }   
                else
                {
                    s = "select * from issue where bookid='" + TextBox1.Text + "'";
                    da = new SqlDataAdapter(s, con);
                    ds = new DataSet();
                    da.Fill(ds);

                    if (ds.Tables[0].Rows.Count==0)
                    {
                        s = " insert into issue values('" + TextBox1.Text + "','" + TextBox2.Text + "','" + Label1.Text + "','" + Label2.Text + "')";
                        cmd = new SqlCommand(s, con);
                        cmd.ExecuteNonQuery();

                        Response.Write("<script>alert('Submit Sucsessfully') </script>");
                    }
                    else
                    {
                        Response.Write("<script>alert('Book Not Available') </script>");

                    }
                }
            }
            TextBox1.Text = "";
            TextBox2.Text = "";
        }
    }
}