using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;


using System.Data;
using System.Data.SqlClient;
using System.Configuration;

namespace studentinformationCRUDOperation
{
    public partial class WebForm1 : System.Web.UI.Page
    {

        string cs = ConfigurationManager.ConnectionStrings["dbCon"].ConnectionString;
        SqlConnection con;
        SqlCommand cmd;
        SqlDataAdapter adapter;
        DataTable dt;

        public void DataLoad()
        {
            if (Page.IsPostBack)
            {
                dgviewstudents.DataBind();
            }
        }

        public void ClearAllData()
        {
            txtname.Text = "";
            txtemail.Text = "";
            txtdob.Text = DateTime.Today.Date.ToString();
            ddlgender.SelectedValue = ddlgender.Items[0].ToString();
            chkboxagree.Checked = false;
            lblmessage.Text = "";
        }


        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void GridView1_SelectedIndexChanged(object sender, EventArgs e)
        {
            lblsid.Text = dgviewstudents.SelectedRow.Cells[1].Text;
            txtname.Text = dgviewstudents.SelectedRow.Cells[2].Text;
            txtemail.Text = dgviewstudents.SelectedRow.Cells[3].Text;
            ddlgender.Text = dgviewstudents.SelectedRow.Cells[4].Text;
            txtdob.Text = dgviewstudents.SelectedRow.Cells[5].Text;

        }

        protected void btnadd_Click(object sender, EventArgs e)
        {
            if(txtname.Text!="" &&  txtemail.Text!="" && chkboxagree.Checked)
            {
                using(con=new SqlConnection(cs))
                {
                    con.Open();
                    cmd = new SqlCommand("Insert into students (name, email,gender, birthdate) Values(@name , @email, @gender ,@birthdate)", con);
                    cmd.Parameters.AddWithValue("@name",txtname.Text);
                    cmd.Parameters.AddWithValue("email", txtemail.Text);
                    cmd.Parameters.AddWithValue("@gender", ddlgender.SelectedValue);
                    cmd.Parameters.AddWithValue("@birthdate",txtdob.Text);
                    cmd.ExecuteNonQuery();
                    con.Close();
                    DataLoad();
                    ClearAllData();
                }
            }
            else
            {
                lblmessage.Text = "Fill all information";
            }
        }

        protected void btnupdate_Click(object sender, EventArgs e)
        {
            if (txtname.Text != "" && txtemail.Text != "" && chkboxagree.Checked)
            {
                using (con = new SqlConnection(cs))
                {
                    con.Open();
                    cmd = new SqlCommand("Update students Set name=@name, email=@email ,gender=@gender ,  birthdate=@birthdate where StudentID= @studentid ", con);
                    cmd.Parameters.AddWithValue("@name", txtname.Text);
                    cmd.Parameters.AddWithValue("email", txtemail.Text);
                    cmd.Parameters.AddWithValue("@gender", ddlgender.SelectedValue);
                    cmd.Parameters.AddWithValue("@birthdate", txtdob.Text);
                    cmd.Parameters.AddWithValue("@studentid", lblsid.Text);
                    cmd.ExecuteNonQuery();
                    con.Close();
                    DataLoad();
                    ClearAllData();
                }
            }
            else
            {
                lblmessage.Text = "Fill all information";
            }
        }

        protected void btndelete_Click(object sender, EventArgs e)
        {
            using(con = new SqlConnection(cs))
            {
                con.Open();
                cmd = new SqlCommand("Delete from students where StudentID= @studentid", con);
                cmd.Parameters.AddWithValue("@studentid" , lblsid.Text);
                cmd.ExecuteNonQuery();
                con.Close();
                DataLoad();
                ClearAllData();
            }
        }

        protected void btnCancel_Click(object sender, EventArgs e)
        {
            //ClearAllData();
            ClearAllData();
        }
    }
}