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
    public partial class detailstudent : System.Web.UI.Page
    {
        SqlConnection con;
        SqlDataAdapter da;
        protected void Page_Load(object sender, EventArgs e)
        {
            con = new SqlConnection("Data Source=DESKTOP-RBL2OR4;Initial Catalog=FinalLibrary;Integrated Security=True;");
            con.Open();

            string s;
            DataSet ds;
            int b;

            b = Convert.ToInt32(Request.QueryString["b"].ToString());

            s = "select * from student where studentid=" + b + "";
            da = new SqlDataAdapter(s, con);
            ds = new DataSet();
            da.Fill(ds);

            if (ds.Tables[0].Rows.Count==0)
            {
                Response.Write("<script>alert('Student Not Found') </script>");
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
                Label8.Text = ds.Tables[0].Rows[0][7].ToString();
            }
        }

        protected void LinkButton1_Click(object sender, EventArgs e)
        {
            Response.Redirect("booksubmit.aspx");
        }
    }
}