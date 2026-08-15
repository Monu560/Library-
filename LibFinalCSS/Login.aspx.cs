using System;
using System.Data;
using System.Data.SqlClient;

namespace LibFinalCSS
{
    public partial class Login : System.Web.UI.Page
    {
        SqlConnection con;
        SqlDataAdapter da;
        protected void Page_Load(object sender, EventArgs e)
        {
            con = new SqlConnection("Data Source=DESKTOP-RBL2OR4;Initial Catalog=FinalLibrary;Integrated Security=True;");
            con.Open();

        }

        protected void Button1_Click1(object sender, EventArgs e)
        {
            string s;
            DataSet ds;

            s = "select * from login where loginid='" + TextBox1.Text + "' and password='" + TextBox2.Text + "'";
            da = new SqlDataAdapter(s, con);
            ds = new DataSet();
            da.Fill(ds);

            if (ds.Tables[0].Rows.Count == 0)
            {
                s = "select * from student where username='" + TextBox1.Text + "'and password='" + TextBox2.Text + "'";
                da = new SqlDataAdapter(s, con);
                ds = new DataSet();
                da.Fill(ds);

                if (ds.Tables[0].Rows.Count == 0)
                {
                    Response.Write("<script>alert('Invalid id & password') </script>");
                    TextBox1.Text = "";
                    TextBox2.Text = "";
                }
                else
                {
                    Session["studentid"] = ds.Tables[0].Rows[0][0].ToString();
                    Response.Redirect("stprofile1.aspx");
                }
            }
            else
            {
                Response.Redirect("home.aspx");
            }
        }
    }
  }
