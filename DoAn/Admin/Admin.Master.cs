using System;

namespace DoAn.Admin
{
    public partial class Admin : System.Web.UI.MasterPage
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                
                if (Session["MaNguoiDung"] == null || Session["MaChucVu"] == null)
                {
                    Response.Redirect("~/Client/DangNhap.aspx");
                }
                else
                {
                    ltrAdminName.Text = Session["HoTen"].ToString();
                }
            }
        }
    }
}