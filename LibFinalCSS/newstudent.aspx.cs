using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;
using System.Data;
using System.Diagnostics.Eventing.Reader;

namespace LibFinalCSS
{
    public partial class newstudent : System.Web.UI.Page
    {
        SqlConnection con;
        SqlCommand cmd;
        SqlDataAdapter da;
       
        protected void Page_Load(object sender, EventArgs e)
        {
            con = new SqlConnection("Data Source=DESKTOP-RBL2OR4;Initial Catalog=FinalLibrary;Integrated Security=True;");
            con.Open();

            string s;
            int id;
            DataSet ds;

            s = "select studentid from student order by studentid desc";
            da = new SqlDataAdapter(s,con);
            ds = new DataSet();
            da.Fill(ds);

            if (ds.Tables[0].Rows.Count==0)
            {
                id = 1;
            }
            else
            {
                id = Convert.ToInt32(ds.Tables[0].Rows[0][0])+1;
                    
            }

            Label1.Text = id.ToString();
        }

        protected void Button1_Click(object sender, EventArgs e)
        {
            if (TextBox1.Text == "" || TextBox2.Text == "" || TextBox3.Text == "" || TextBox4.Text == "" || TextBox5.Text == "" || TextBox6.Text == "" || TextBox7.Text == "")
            {
                Response.Write("<script>alert('Empty Box')</script");
            }
            else
            {
                string s;
                s= "insert into student values('"+Label1.Text+"','"+TextBox1.Text+"','"+TextBox2.Text+"','"+TextBox3.Text+"','"+TextBox4.Text+"','"+TextBox5.Text+"','"+TextBox6.Text+"','"+TextBox7.Text+"')";
                cmd = new SqlCommand(s, con);
                cmd.ExecuteNonQuery();

                Label1.Text = (Convert.ToInt32(Label1.Text) + 1).ToString();
                TextBox1.Text = "";
                TextBox2.Text = "";
                TextBox3.Text = "";
                TextBox4.Text = "";
                TextBox5.Text = "";
                TextBox6.Text = "";
                TextBox7.Text = "";
                TextBox1.Focus();

                Response.Write("<script>alert('Submit Sucsessfully') </script");
            }
        }
    }
}