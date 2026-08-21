using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace F_Project
{
    public partial class A_Books : System.Web.UI.Page
    {
        SqlConnection con = new SqlConnection(ConfigurationManager.ConnectionStrings["connstr"].ConnectionString);

        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void btnAddBook_Click(object sender, EventArgs e)
        {
            con.Close();
            SqlCommand cmd = new SqlCommand("insert into Books values (@name,@author, @language)", con);
            cmd.Parameters.AddWithValue("@name", txtName.Text);
            cmd.Parameters.AddWithValue("@author", txtAuthor.Text);
            cmd.Parameters.AddWithValue("@language", txtLanguage.Text);

            con.Open();
            cmd.ExecuteNonQuery();

            txtName.Text = "";
            txtAuthor.Text = "";
            txtLanguage.Text = "";



            this.ClientScript.RegisterStartupScript(this.GetType(), "SweetAlert", "swal('Book Added..!','','success');", true);


        }
    }
}