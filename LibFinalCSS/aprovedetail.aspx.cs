using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Drawing;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace LibFinalCSS
{
    public partial class aprovedetail : System.Web.UI.Page
    {
        SqlConnection con;
        SqlDataAdapter da;
        SqlCommand cmd;
        protected void Page_Load(object sender, EventArgs e)
        {
            con = new SqlConnection("Data Source=DESKTOP-RBL2OR4;Initial Catalog=FinalLibrary;Integrated Security=True;");
            con.Open();

            string s;
            int a;
            a = Convert.ToInt32(Request.QueryString["a"].ToString());
            DataSet ds;

            s = "select * from request where requestid=" + a + "";
            da = new SqlDataAdapter(s, con);
            ds = new DataSet();
            da.Fill(ds);

            if (ds.Tables[0].Rows.Count==0)
            {
                Response.Write("<script>alert('Record Not Found') </script>");
            }
            else
            {
                Label1.Text = ds.Tables[0].Rows[0][0].ToString();
                Label2.Text = ds.Tables[0].Rows[0][1].ToString();
                Label3.Text = ds.Tables[0].Rows[0][2].ToString();
                Label4.Text = ds.Tables[0].Rows[0][3].ToString();
                Label5.Text = ds.Tables[0].Rows[0][4].ToString();
                Label6.Text = ds.Tables[0].Rows[0][5].ToString();
                Label7.Text = ds.Tables[0].Rows[0][6].ToString();
            }
        }

        protected void Button1_Click(object sender, EventArgs e)
        {
            string s;

            s = "update request set status='Accepted' where requestid='" + Label2.Text + "'";
            cmd= new SqlCommand(s, con);
            cmd.ExecuteNonQuery();

            Response.Redirect("sprequest.aspx");
        }

        protected void Button2_Click(object sender, EventArgs e)
        {
            string s;

            s = "update request set status='Rejected' where requestid='" + Label2.Text + "'";
            cmd = new SqlCommand(s, con);
            cmd.ExecuteNonQuery();

            Response.Redirect("sprequest.aspx");
        }

        protected void Button3_Click(object sender, EventArgs e)
        {
            string s;

            s = "update request set status='Ordered' where requestid='" + Label2.Text + "'";
            cmd = new SqlCommand(s, con);
            cmd.ExecuteNonQuery();

            Response.Redirect("sprequest.aspx");
        }

        protected void Button4_Click(object sender, EventArgs e)
        {
            string s;

            s = "update request set status='Available' where requestid='" + Label2.Text + "'";
            cmd = new SqlCommand(s, con);
            cmd.ExecuteNonQuery();

            Response.Redirect("sprequest.aspx");
        }

        protected void LinkButton1_Click(object sender, EventArgs e)
        {
            Response.Redirect("sprequest.aspx");

        }
    }
}