using Npgsql;
using System;
using System.Collections.Generic;
using System.Configuration;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace demo
{
    public partial class Login : System.Web.UI.Page
    {
        NpgsqlConnection con = new NpgsqlConnection(
            ConfigurationManager.ConnectionStrings["DemoDB"].ConnectionString);

        protected void btnLogin_Click(object sender, EventArgs e)
        {
            string query = "SELECT username, fullname FROM app_users WHERE username = @u AND password = @p";

            NpgsqlCommand cmd = new NpgsqlCommand(query, con);

            cmd.Parameters.AddWithValue("@u", txtUser.Text.Trim());
            cmd.Parameters.AddWithValue("@p", txtPassword.Text.Trim());

            con.Open();

            NpgsqlDataReader dr = cmd.ExecuteReader();

            if (dr.Read())
            {
                Session["UserName"] = dr["username"].ToString();
                Session["FullName"] = dr["fullname"].ToString();

                Response.Redirect("Home.aspx");
            }
            else
            {
                lblMsg.Text = "Invalid Username or Password";
            }

            dr.Close();
            con.Close();
        }
    }
}