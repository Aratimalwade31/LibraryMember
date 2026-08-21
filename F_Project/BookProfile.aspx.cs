using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Drawing;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Xml.Linq;

namespace F_Project
{
    public partial class BookProfile : System.Web.UI.Page
    {
        SqlConnection con = new SqlConnection(ConfigurationManager.ConnectionStrings["connstr"].ConnectionString);

        protected void Page_Load(object sender, EventArgs e)
        {
            gvdata.DataSource = GetEmployeeList();
            gvdata.DataBind();
        }

        DataSet GetEmployeeList()
        {
            con.Close();
            SqlCommand cmd = new SqlCommand("select * from Books order by BookID desc", con);
            con.Open();
            SqlDataAdapter sda = new SqlDataAdapter(cmd);
            DataSet ds = new DataSet();
            sda.Fill(ds);
            return ds;
        }

        protected void btnSave_Click(object sender, EventArgs e)
        {
           
        }
    }
}