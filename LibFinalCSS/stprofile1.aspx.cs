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
	public partial class stprofile1 : System.Web.UI.Page
	{
		SqlConnection con;
		SqlDataAdapter da;
		protected void Page_Load(object sender, EventArgs e)
		{
            con = new SqlConnection("Data Source=DESKTOP-RBL2OR4;Initial Catalog=FinalLibrary;Integrated Security=True;");
            con.Open();

			string s;
			DataSet ds;

			s = "SELECT * FROM student WHERE studentid='" + Session["studentid"] + "'";
            Response.Write(s);
            da = new SqlDataAdapter(s, con);
            ds = new DataSet();
            da.Fill(ds);

            if (ds.Tables[0].Rows.Count > 0)
            {
                Label1.Text = ds.Tables[0].Rows[0]["studentid"].ToString();
                Label2.Text = ds.Tables[0].Rows[0]["name"].ToString();
                Label3.Text = ds.Tables[0].Rows[0]["gender"].ToString();
                Label4.Text = ds.Tables[0].Rows[0]["branch"].ToString();
                Label5.Text = ds.Tables[0].Rows[0]["semester"].ToString();
                Label6.Text = ds.Tables[0].Rows[0]["contact"].ToString();
                Label7.Text = ds.Tables[0].Rows[0]["username"].ToString();
                Label8.Text = ds.Tables[0].Rows[0]["password"].ToString();
            }
            else
            {
                Response.Write("Student not found.");
            }
        }
	}	
}