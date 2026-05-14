using System;
using System.Data;
using System.Web.UI;
using System.Web.UI.WebControls;
using DoAn;

namespace DoAn.Admin
{
    public partial class KhachHang : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack) LoadData();
        }

        private void LoadData()
        {
            // MaChucVu IS NULL tức là Khách hàng
            rptKhachHang.DataSource = DBAccess.docDTable("SELECT * FROM NguoiDung WHERE MaChucVu IS NULL ORDER BY MaNguoiDung DESC");
            rptKhachHang.DataBind();
        }

        protected void btnMoModalAdd_Click(object sender, EventArgs e)
        {
            hdMaKhachHang.Value = "";
            txtHoTen.Text = txtEmail.Text = txtSDT.Text = txtCCCD.Text = txtNgaySinh.Text = "";
            ltrTitle.Text = "THÊM KHÁCH HÀNG MỚI";
            ScriptManager.RegisterStartupScript(this, GetType(), "Pop", "openModal();", true);
        }

        protected void btnLuu_Click(object sender, EventArgs e)
        {
            string pass = string.IsNullOrEmpty(txtMatKhau.Text) ? "" : DBAccess.Hash(txtMatKhau.Text);
            string sql = "";

            if (string.IsNullOrEmpty(hdMaKhachHang.Value)) // Thêm mới
            {
                sql = string.Format("INSERT INTO NguoiDung (HoTen, Email, MatKhau, SoDienThoai, NgaySinh, CCCD, KichHoat, TrangThai) VALUES (N'{0}', '{1}', '{2}', '{3}', '{4}', '{5}', 1, {6})",
                    txtHoTen.Text, txtEmail.Text, pass, txtSDT.Text, txtNgaySinh.Text, txtCCCD.Text, ddlTrangThai.SelectedValue);
            }
            else // Cập nhật
            {
                string updatePass = string.IsNullOrEmpty(pass) ? "" : ", MatKhau='" + pass + "'";
                sql = string.Format("UPDATE NguoiDung SET HoTen=N'{0}', Email='{1}', SoDienThoai='{2}', NgaySinh='{3}', CCCD='{4}', TrangThai={5} {6} WHERE MaNguoiDung={7}",
                    txtHoTen.Text, txtEmail.Text, txtSDT.Text, txtNgaySinh.Text, txtCCCD.Text, ddlTrangThai.SelectedValue, updatePass, hdMaKhachHang.Value);
            }

            if (DBAccess.xuLy(sql)) { LoadData(); }
        }

        protected void btnEdit_Click(object sender, EventArgs e)
        {
            string id = ((LinkButton)sender).CommandArgument;
            hdMaKhachHang.Value = id;
            DataTable dt = DBAccess.docDTable("SELECT * FROM NguoiDung WHERE MaNguoiDung = " + id);
            if (dt.Rows.Count > 0)
            {
                txtHoTen.Text = dt.Rows[0]["HoTen"].ToString();
                txtEmail.Text = dt.Rows[0]["Email"].ToString();
                txtSDT.Text = dt.Rows[0]["SoDienThoai"].ToString();
                txtCCCD.Text = dt.Rows[0]["CCCD"].ToString();
                txtNgaySinh.Text = Convert.ToDateTime(dt.Rows[0]["NgaySinh"]).ToString("yyyy-MM-dd");
                ddlTrangThai.SelectedValue = dt.Rows[0]["TrangThai"].ToString();
                ltrTitle.Text = "SỬA KHÁCH HÀNG: " + dt.Rows[0]["HoTen"].ToString();
                ScriptManager.RegisterStartupScript(this, GetType(), "Pop", "openModal();", true);
            }
        }

        protected void btnDelete_Click(object sender, EventArgs e)
        {
            DBAccess.xuLy("DELETE FROM NguoiDung WHERE MaNguoiDung = " + ((LinkButton)sender).CommandArgument);
            LoadData();
        }
    }
}