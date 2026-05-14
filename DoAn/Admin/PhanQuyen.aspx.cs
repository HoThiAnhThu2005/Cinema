using System;
using System.Data;
using System.Web.UI;
using System.Web.UI.WebControls;
using DoAn;

namespace DoAn.Admin
{
    public partial class PhanQuyen : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadDanhSachChucVu();

                // Mặc định load quyền cho chức vụ đầu tiên nếu có
                DataTable dt = DBAccess.docDTable("SELECT TOP 1 MaChucVu, TenChucVu FROM ChucVu");
                if (dt.Rows.Count > 0)
                {
                    hdMaChucVuDangChon.Value = dt.Rows[0]["MaChucVu"].ToString();
                    lblChucVuDangChon.Text = dt.Rows[0]["TenChucVu"].ToString();
                    LoadPhanQuyen(hdMaChucVuDangChon.Value);
                }
            }
        }

        // Tải danh sách Chức vụ cột bên trái
        private void LoadDanhSachChucVu()
        {
            string sql = "SELECT * FROM ChucVu ORDER BY MaChucVu ASC";
            rptChucVu.DataSource = DBAccess.docDTable(sql);
            rptChucVu.DataBind();
        }

        // Tải danh sách quyền (Đã cấp & Chưa cấp) cột bên phải
        private void LoadPhanQuyen(string maChucVu)
        {
            if (string.IsNullOrEmpty(maChucVu)) return;

            // 1. Load Kho chức năng (Các chức năng CHƯA được cấp cho chức vụ này)
            string sqlChuaCap = string.Format(@"
                SELECT * FROM ChucNang 
                WHERE MaChucNang NOT IN (SELECT MaChucNang FROM ChucVu_ChucNang WHERE MaChucVu = {0})", maChucVu);
            DataTable dtChuaCap = DBAccess.docDTable(sqlChuaCap);
            rptKhoChucNang.DataSource = dtChuaCap;
            rptKhoChucNang.DataBind();

            // 2. Load Quyền đã cấp
            string sqlDaCap = string.Format(@"
                SELECT cn.* FROM ChucNang cn 
                JOIN ChucVu_ChucNang cvcn ON cn.MaChucNang = cvcn.MaChucNang 
                WHERE cvcn.MaChucVu = {0}", maChucVu);
            DataTable dtDaCap = DBAccess.docDTable(sqlDaCap);
            rptQuyenDaCap.DataSource = dtDaCap;
            rptQuyenDaCap.DataBind();

            // 3. Cập nhật thống kê số lượng
            string totalFunc = DBAccess.docGiaTriDon("SELECT COUNT(*) FROM ChucNang")?.ToString();
            lblTongChucNang.Text = totalFunc;
            lblDaCap.Text = dtDaCap.Rows.Count.ToString();
        }

        // Xử lý các sự kiện Click (Sửa, Xóa, Chọn) trên danh sách Chức vụ
        protected void rptChucVu_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
            string maChucVu = e.CommandArgument.ToString();

            if (e.CommandName == "SelectRole")
            {
                // Chọn chức vụ để hiển thị phân quyền
                hdMaChucVuDangChon.Value = maChucVu;
                string tenCV = DBAccess.docGiaTriDon("SELECT TenChucVu FROM ChucVu WHERE MaChucVu = " + maChucVu)?.ToString();
                lblChucVuDangChon.Text = tenCV;

                LoadDanhSachChucVu(); // Load lại để đổi màu Active
                LoadPhanQuyen(maChucVu);
            }
            else if (e.CommandName == "EditRole")
            {
                // Mở modal sửa thông tin chức vụ
                hdMaChucVuSua.Value = maChucVu;
                DataTable dt = DBAccess.docDTable("SELECT * FROM ChucVu WHERE MaChucVu = " + maChucVu);
                if (dt.Rows.Count > 0)
                {
                    txtTenChucVu.Text = dt.Rows[0]["TenChucVu"].ToString();
                    txtSlug.Text = dt.Rows[0]["Slug"].ToString();
                    rblTrangThai.SelectedValue = dt.Rows[0]["TrangThai"].ToString();
                    ltrModalTitle.Text = "CẬP NHẬT CHỨC VỤ";
                    ScriptManager.RegisterStartupScript(this, GetType(), "Pop", "openModal();", true);
                }
            }
            else if (e.CommandName == "DeleteRole")
            {
                // Xóa quyền đã cấp trước, sau đó mới xóa chức vụ
                DBAccess.xuLy("DELETE FROM ChucVu_ChucNang WHERE MaChucVu = " + maChucVu);
                DBAccess.xuLy("DELETE FROM ChucVu WHERE MaChucVu = " + maChucVu);
                LoadDanhSachChucVu();
            }
        }

        // Xử lý nút Thêm mới/Cập nhật Chức vụ
        protected void btnLuu_Click(object sender, EventArgs e)
        {
            string ten = txtTenChucVu.Text.Trim();
            string slug = txtSlug.Text.Trim();
            string status = rblTrangThai.SelectedValue;

            if (string.IsNullOrEmpty(ten)) return;

            string sql = "";
            if (string.IsNullOrEmpty(hdMaChucVuSua.Value))
            {
                sql = string.Format("INSERT INTO ChucVu (TenChucVu, Slug, TrangThai) VALUES (N'{0}', '{1}', {2})", ten, slug, status);
            }
            else
            {
                sql = string.Format("UPDATE ChucVu SET TenChucVu=N'{0}', Slug='{1}', TrangThai={2} WHERE MaChucVu={3}", ten, slug, status, hdMaChucVuSua.Value);
            }

            if (DBAccess.xuLy(sql))
            {
                hdMaChucVuSua.Value = "";
                txtTenChucVu.Text = txtSlug.Text = "";
                LoadDanhSachChucVu();
            }
        }

        // Bấm dấu [+] ở Kho chức năng -> Cấp quyền
        protected void rptKhoChucNang_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
            if (e.CommandName == "AddPermission" && !string.IsNullOrEmpty(hdMaChucVuDangChon.Value))
            {
                string maChucNang = e.CommandArgument.ToString();
                string sql = string.Format("INSERT INTO ChucVu_ChucNang (MaChucVu, MaChucNang) VALUES ({0}, {1})", hdMaChucVuDangChon.Value, maChucNang);
                DBAccess.xuLy(sql);

                // Load lại danh sách quyền
                LoadPhanQuyen(hdMaChucVuDangChon.Value);
            }
        }

        // Bấm dấu [-] ở Quyền đã cấp -> Thu hồi quyền
        protected void rptQuyenDaCap_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
            if (e.CommandName == "RemovePermission" && !string.IsNullOrEmpty(hdMaChucVuDangChon.Value))
            {
                string maChucNang = e.CommandArgument.ToString();
                string sql = string.Format("DELETE FROM ChucVu_ChucNang WHERE MaChucVu = {0} AND MaChucNang = {1}", hdMaChucVuDangChon.Value, maChucNang);
                DBAccess.xuLy(sql);

                // Load lại danh sách quyền
                LoadPhanQuyen(hdMaChucVuDangChon.Value);
            }
        }
    }
}