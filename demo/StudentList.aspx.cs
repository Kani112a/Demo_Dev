using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace demo
{
    public partial class StudentList : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["UserName"] == null)
            {
                Response.Redirect("Login.aspx");
            }

            if (!IsPostBack)
            {
                DataTable dt = new DataTable();

                dt.Columns.Add("Id");
                dt.Columns.Add("Name");
                dt.Columns.Add("Department");

                dt.Rows.Add("1", "John", "CSE");
                dt.Rows.Add("2", "David", "ECE");
                dt.Rows.Add("3", "Smith", "EEE");

                GridView1.DataSource = dt;
                GridView1.DataBind();
            }
        }
    }
}