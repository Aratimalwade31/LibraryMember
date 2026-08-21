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
    public partial class RequestBook : System.Web.UI.Page
    {
        SqlConnection con = new SqlConnection(ConfigurationManager.ConnectionStrings["connstr"].ConnectionString);

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                string BookID = Request.QueryString["BookID"];
                txtBookID.Text = BookID;

                con.Open();
                if (BookID!=null)
                { 
                SqlCommand cmd = new SqlCommand("SELECT BookID FROM Books WHERE BookID=@BookID", con);
                cmd.Parameters.AddWithValue("@BookID", BookID);

                SqlDataReader  sdr = cmd.ExecuteReader();

                if (sdr.Read())
                {
                    txtTitle.Text = sdr["Title"].ToString();
                }

                con.Close();
            }
        }
            }
            

        protected void btnSubmitRequest_Click(object sender, EventArgs e)
        {
            string BookID = txtBookID.Text;

            // UserID session मधून घ्या (login नंतर store केलेला)
            string UserID = Session["UserID"].ToString();

            con.Open();

            SqlCommand cmd = new SqlCommand("INSERT INTO Request (BookID, UserID) VALUES (@BookID, @UserID )", con);

            cmd.Parameters.AddWithValue("@BookID", BookID);
            cmd.Parameters.AddWithValue("@UserID", UserID);

            cmd.ExecuteNonQuery();
            con.Close();


            this.ClientScript.RegisterStartupScript(this.GetType(), "SweetAlert", "swal('Request Submited Successfully..!','','success');", true);
        }
    }
}