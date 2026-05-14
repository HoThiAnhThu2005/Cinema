using System;

namespace DoAn.Client
{
    public partial class Site : System.Web.UI.MasterPage
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                if (Session["MaNguoiDung"] != null)
                {
                    phChuaDangNhap.Visible = false;
                    phDaDangNhap.Visible = true;

                    string[] arrName = Session["HoTen"].ToString().Split(' ');
                    ltrTenKhach.Text = arrName[arrName.Length - 1]; // Lấy Tên
                }
                else
                {
                    phChuaDangNhap.Visible = true;
                    phDaDangNhap.Visible = false;
                }
            }
        }
    }
}