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
    public partial class B_Profile : System.Web.UI.Page
    {
        SqlConnection con = new SqlConnection(ConfigurationManager.ConnectionStrings["connstr"].ConnectionString);

        protected void Page_Load(object sender, EventArgs e)
        {
            GetData();
        }

        void GetData()
        {
            con.Close();
            SqlCommand cmd = new SqlCommand("select * from Books where BookID=@BookID", con);
            cmd.Parameters.AddWithValue("@BookID", Request.QueryString["id"] != null);
            con.Open();
            SqlDataReader sdr = cmd.ExecuteReader();
            if (sdr.HasRows)
            {
                sdr.Read();
                txtName.Text = sdr.GetValue(1).ToString();
                txtAuthor.Text = sdr.GetValue(2).ToString();
                txtLanguage.Text = sdr.GetValue(3).ToString();
            }
        }
    }
}