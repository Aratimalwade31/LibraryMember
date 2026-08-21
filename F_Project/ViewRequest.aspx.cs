using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace F_Project
{
    public partial class ViewRequest : System.Web.UI.Page
    {
        SqlConnection con = new SqlConnection(ConfigurationManager.ConnectionStrings["connstr"].ConnectionString);

        protected void Page_Load(object sender, EventArgs e)
        {
            gvdata.DataSource = GetA_Book();
            gvdata.DataBind();
        }

        DataSet GetA_Book()
        {
            con.Close();
            SqlCommand cmd = new SqlCommand("select * from Request INNER JOIN Users ON Request.UserID =Users.UserID", con);
            con.Open();
            SqlDataAdapter sda = new SqlDataAdapter(cmd);
            DataSet ds = new DataSet();
            sda.Fill(ds);
            return ds;
        }
    }
}