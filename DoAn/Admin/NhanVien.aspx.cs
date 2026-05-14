using System;
using System.Data;
using System.Web.UI;
using System.Web.UI.WebControls;
using DoAn; // Namespace chứa class DBAccess

namespace DoAn.Admin
{
    public partial class NhanVien : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadDropdownChucVu();
                LoadDanhSachNhanVien();
            }
        }

        // 1. Tải danh sách Chức vụ vào DropDownList
        private void LoadDropdownChucVu()
        {
            string sql = "SELECT MaChucVu, TenChucVu FROM ChucVu WHERE TrangThai = 1";
            DataTable dt = DBAccess.docDTable(sql);

            ddlChucVu.DataSource = dt;
            ddlChucVu.DataTextField = "TenChucVu";
            ddlChucVu.DataValueField = "MaChucVu";
            ddlChucVu.DataBind();
            ddlChucVu.Items.Insert(0, new ListItem("-- Chọn chức vụ --", ""));
        }

        // 2. Tải danh sách Nhân viên (Người dùng có MaChucVu IS NOT NULL)
        private void LoadDanhSachNhanVien()
        {
            string sql = @"SELECT nd.*, cv.TenChucVu 
                           FROM NguoiDung nd 
                           INNER JOIN ChucVu cv ON nd.MaChucVu = cv.MaChucVu 
                           ORDER BY nd.MaNguoiDung DESC";

            DataTable dt = DBAccess.docDTable(sql);
            rptNhanVien.DataSource = dt;
            rptNhanVien.DataBind();
        }

        // 3. Mở Modal để Thêm mới
        protected void btnMoThem_Click(object sender, EventArgs e)
        {
            hdMaNhanVien.Value = ""; // Xóa ID để xác định đây là THÊM MỚI
            ResetForm();
            ltrTitle.Text = "THÊM NHÂN VIÊN MỚI";
            ScriptManager.RegisterStartupScript(this, GetType(), "Pop", "openModal();", true);
        }

        // 4. Xử lý Lưu (Cả Thêm mới và Cập nhật)
        protected void btnLuu_Click(object sender, EventArgs e)
        {
            string hoTen = txtHoTen.Text.Trim();
            string email = txtEmail.Text.Trim();
            string sdt = txtSoDienThoai.Text.Trim();
            string diaChi = txtDiaChi.Text.Trim();
            string cccd = txtCCCD.Text.Trim();
            string ngaySinh = txtNgaySinh.Text;
            string maChucVu = ddlChucVu.SelectedValue;
            string trangThai = ddlTrangThai.SelectedValue;

            // Kiểm tra các trường bắt buộc
            if (string.IsNullOrEmpty(hoTen) || string.IsNullOrEmpty(email) || string.IsNullOrEmpty(maChucVu))
            {
                Response.Write("<script>alert('Vui lòng nhập đầy đủ Họ tên, Email và Chọn chức vụ!');</script>");
                ScriptManager.RegisterStartupScript(this, GetType(), "Pop", "openModal();", true);
                return;
            }

            string sql = "";
            string passHash = string.IsNullOrEmpty(txtMatKhau.Text) ? "" : DBAccess.Hash(txtMatKhau.Text);

            if (string.IsNullOrEmpty(hdMaNhanVien.Value))
            {
                // THÊM MỚI
                sql = string.Format(
                    "INSERT INTO NguoiDung (HoTen, Email, MatKhau, SoDienThoai, DiaChi, NgaySinh, CCCD, MaChucVu, KichHoat, TrangThai) " +
                    "VALUES (N'{0}', '{1}', '{2}', '{3}', N'{4}', '{5}', '{6}', {7}, 1, {8})",
                    hoTen, email, passHash, sdt, diaChi, ngaySinh, cccd, maChucVu, trangThai);
            }
            else
            {
                // CẬP NHẬT
                string updatePass = string.IsNullOrEmpty(passHash) ? "" : ", MatKhau='" + passHash + "'";

                sql = string.Format(
                    "UPDATE NguoiDung SET HoTen=N'{0}', Email='{1}', SoDienThoai='{2}', DiaChi=N'{3}', " +
                    "NgaySinh='{4}', CCCD='{5}', MaChucVu={6}, TrangThai={7} {8} WHERE MaNguoiDung={9}",
                    hoTen, email, sdt, diaChi, ngaySinh, cccd, maChucVu, trangThai, updatePass, hdMaNhanVien.Value);
            }

            if (DBAccess.xuLy(sql))
            {
                LoadDanhSachNhanVien();
                Response.Write("<script>alert('Lưu thông tin nhân viên thành công!');</script>");
            }
            else
            {
                Response.Write("<script>alert('Có lỗi xảy ra, email này có thể đã tồn tại trong hệ thống!');</script>");
            }
        }

        // 5. Mở Modal và nạp dữ liệu để Sửa
        protected void btnEdit_Click(object sender, EventArgs e)
        {
            string id = ((LinkButton)sender).CommandArgument;
            hdMaNhanVien.Value = id; // Lưu lại ID vào HiddenField

            DataTable dt = DBAccess.docDTable("SELECT * FROM NguoiDung WHERE MaNguoiDung = " + id);

            if (dt.Rows.Count > 0)
            {
                DataRow dr = dt.Rows[0];
                txtHoTen.Text = dr["HoTen"].ToString();
                txtEmail.Text = dr["Email"].ToString();
                txtSoDienThoai.Text = dr["SoDienThoai"].ToString();
                txtDiaChi.Text = dr["DiaChi"].ToString();
                txtCCCD.Text = dr["CCCD"].ToString();
                txtMatKhau.Text = ""; // Luôn để trống mật khẩu khi sửa

                if (dr["NgaySinh"] != DBNull.Value)
                {
                    txtNgaySinh.Text = Convert.ToDateTime(dr["NgaySinh"]).ToString("yyyy-MM-dd");
                }

                ddlChucVu.SelectedValue = dr["MaChucVu"].ToString();
                ddlTrangThai.SelectedValue = dr["TrangThai"].ToString();

                ltrTitle.Text = "CẬP NHẬT NHÂN VIÊN: " + dr["HoTen"].ToString().ToUpper();
                ScriptManager.RegisterStartupScript(this, GetType(), "Pop", "openModal();", true);
            }
        }

        // 6. Xử lý Xóa nhân viên
        protected void btnDelete_Click(object sender, EventArgs e)
        {
            string id = ((LinkButton)sender).CommandArgument;
            string sql = "DELETE FROM NguoiDung WHERE MaNguoiDung = " + id;

            if (DBAccess.xuLy(sql))
            {
                LoadDanhSachNhanVien();
                Response.Write("<script>alert('Đã xóa nhân viên thành công!');</script>");
            }
        }

        // 7. Làm mới form nhập liệu
        private void ResetForm()
        {
            txtHoTen.Text = txtEmail.Text = txtMatKhau.Text = txtSoDienThoai.Text = "";
            txtDiaChi.Text = txtNgaySinh.Text = txtCCCD.Text = "";
            ddlChucVu.SelectedIndex = 0;
            ddlTrangThai.SelectedIndex = 0;
        }
    }
}