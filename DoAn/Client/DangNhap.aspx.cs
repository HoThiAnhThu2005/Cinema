using System;
using System.Data;
using DoAn;

namespace DoAn.Client
{
    public partial class DangNhap : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                lblThongBao.Visible = false;
            }
        }

        protected void btnDangNhap_Click(object sender, EventArgs e)
        {
            try
            {
                string email = txtEmail.Text.Trim();
                string matKhau = txtMatKhau.Text;

                // 1. Mã hóa mật khẩu người dùng nhập vào
                string mkMaHoa = DBAccess.Hash(matKhau);

                // 2. Truy vấn
                string sql = string.Format(
                    "SELECT * FROM NguoiDung WHERE Email = '{0}' AND MatKhau = '{1}' AND TrangThai = 1",
                    email, mkMaHoa
                );

                System.Data.DataTable dt = DBAccess.docDTable(sql);

                if (dt.Rows.Count > 0)
                {
                    // Đăng nhập thành công
                    Session["MaNguoiDung"] = dt.Rows[0]["MaNguoiDung"].ToString();
                    Session["HoTen"] = dt.Rows[0]["HoTen"].ToString();
                    Session["Email"] = dt.Rows[0]["Email"].ToString();

                    string maChucVu = dt.Rows[0]["MaChucVu"].ToString();

                    if (!string.IsNullOrEmpty(maChucVu))
                    {
                        // Là Admin / Nhân viên
                        Session["MaChucVu"] = maChucVu;
                        Response.Redirect("../Admin/Dashboard.aspx", false);
                        Context.ApplicationInstance.CompleteRequest();
                    }
                    else
                    {
                        // Là Khách hàng
                        Response.Redirect("TrangChu.aspx", false);
                        Context.ApplicationInstance.CompleteRequest();
                    }
                }
                else
                {
                    lblThongBao.Visible = true;
                    lblThongBao.Text = "Email hoặc mật khẩu không chính xác!";
                }
            }
            catch (Exception ex)
            {
                lblThongBao.Visible = true;
                lblThongBao.Text = "Lỗi hệ thống: " + ex.Message;
            }
        }
    }
}