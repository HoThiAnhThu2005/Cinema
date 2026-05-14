using System;
using DoAn; 

namespace DoAn.Client
{
    public partial class DangKy : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
        }

        protected void btnDangKy_Click(object sender, EventArgs e)
        {
            // 1. Lấy dữ liệu từ giao diện
            string hoTen = txtHoTen.Text.Trim();
            string email = txtEmail.Text.Trim();
            string sdt = txtSoDienThoai.Text.Trim();
            string cccd = txtCCCD.Text.Trim();
            string ngaySinh = txtNgaySinh.Text;
            string matKhau = txtMatKhau.Text;
            string nhapLaiMK = txtNhapLaiMatKhau.Text;

            // 2. Kiểm tra dữ liệu cơ bản
            if (matKhau != nhapLaiMK)
            {
                lblThongBao.Text = "Mật khẩu nhập lại không khớp!";
                lblThongBao.CssClass = "text-danger fw-bold";
                return;
            }

            if (!chkDongY.Checked)
            {
                lblThongBao.Text = "Bạn phải đồng ý với điều khoản sử dụng!";
                lblThongBao.CssClass = "text-danger fw-bold";
                return;
            }

            // 3. Mã hóa mật khẩu
            string mkMaHoa = DBAccess.Hash(matKhau);

            // 4. Lưu vào Database (Mặc định MaChucVu = NULL cho khách hàng)
            string sql = string.Format(
                "INSERT INTO NguoiDung (HoTen, Email, MatKhau, SoDienThoai, CCCD, NgaySinh, KichHoat, TrangThai) " +
                "VALUES (N'{0}', '{1}', '{2}', '{3}', '{4}', '{5}', 1, 1)",
                hoTen, email, mkMaHoa, sdt, cccd, ngaySinh
            );

            if (DBAccess.xuLy(sql))
            {
                // Thông báo thành công và chuyển hướng sau 2 giây (hoặc sang trang đăng nhập luôn)
                Response.Write("<script>alert('Đăng ký thành công!'); window.location='DangNhap.aspx';</script>");
            }
            else
            {
                lblThongBao.Text = "Đăng ký thất bại! Email có thể đã tồn tại.";
                lblThongBao.CssClass = "text-danger fw-bold";
            }
        }
    }
}