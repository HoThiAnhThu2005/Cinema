using System;
using System.Data;
using System.Web.UI;
using System.Web.UI.WebControls;
using DoAn;

namespace DoAn.Admin
{
    public partial class Phim : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadDanhSachPhim();
            }
        }

        private void LoadDanhSachPhim()
        {
            string sql = "SELECT * FROM Phim ORDER BY MaPhim DESC";
            rptPhim.DataSource = DBAccess.docDTable(sql);
            rptPhim.DataBind();
        }

        // Bấm nút "Thêm phim mới"
        protected void btnMoModalThem_Click(object sender, EventArgs e)
        {
            hdMaPhim.Value = ""; // Reset ID để xác định đây là Thêm mới

            // Làm rỗng form
            txtTenPhim.Text = txtTheLoai.Text = txtThoiLuong.Text = "";
            txtDaoDien.Text = txtQuocGia.Text = txtHinhAnh.Text = "";
            txtTrailer.Text = txtNgayPhatHanh.Text = txtMoTa.Text = "";
            ddlTrangThai.SelectedIndex = 0;

            ltrModalTitle.Text = "THÊM BỘ PHIM MỚI";
            ClientScript.RegisterStartupScript(this.GetType(), "Pop", "openModal();", true);
        }

        // Bấm nút "Lưu dữ liệu phim" (Chạy chung cho cả Thêm và Sửa)
        protected void btnLuu_Click(object sender, EventArgs e)
        {
            try
            {
                // 1. Lấy dữ liệu và xử lý dấu nháy đơn (Replace "'" thành "''") để tránh lỗi gãy câu lệnh SQL
                string tenPhim = txtTenPhim.Text.Trim().Replace("'", "''");
                string theLoai = txtTheLoai.Text.Trim().Replace("'", "''");
                string thoiLuong = txtThoiLuong.Text.Trim();
                string daoDien = txtDaoDien.Text.Trim().Replace("'", "''");
                string quocGia = txtQuocGia.Text.Trim().Replace("'", "''");
                string hinhAnh = txtHinhAnh.Text.Trim().Replace("'", "''");
                string trailer = txtTrailer.Text.Trim().Replace("'", "''");
                string moTa = txtMoTa.Text.Trim().Replace("'", "''");
                string trangThai = ddlTrangThai.SelectedValue;

                // Validate bắt buộc nhập
                if (string.IsNullOrEmpty(tenPhim) || string.IsNullOrEmpty(thoiLuong))
                {
                    ClientScript.RegisterStartupScript(this.GetType(), "Alert", "alert('Vui lòng nhập Tên phim và Thời lượng!'); openModal();", true);
                    return;
                }

                // 2. Xử lý an toàn cho Ngày Phát Hành (Nếu để trống thì lưu NULL thay vì chuỗi rỗng)
                string ngayPhatHanh = string.IsNullOrEmpty(txtNgayPhatHanh.Text) ? "NULL" : "'" + txtNgayPhatHanh.Text + "'";

                string sql = "";

                if (string.IsNullOrEmpty(hdMaPhim.Value))
                {
                    // THÊM MỚI (Lưu ý: tham số {7} cho ngày phát hành không có dấu nháy đơn bao quanh vì đã xử lý ở trên)
                    sql = string.Format(@"
                INSERT INTO Phim (TenPhim, TheLoai, ThoiLuong, DaoDien, QuocGia, HinhAnh, Trailer, NgayPhatHanh, MoTa, TrangThai) 
                VALUES (N'{0}', N'{1}', {2}, N'{3}', N'{4}', '{5}', '{6}', {7}, N'{8}', {9})",
                        tenPhim, theLoai, thoiLuong, daoDien, quocGia, hinhAnh, trailer, ngayPhatHanh, moTa, trangThai);
                }
                else
                {
                    // CẬP NHẬT
                    sql = string.Format(@"
                UPDATE Phim SET 
                    TenPhim = N'{0}', TheLoai = N'{1}', ThoiLuong = {2}, DaoDien = N'{3}', QuocGia = N'{4}', 
                    HinhAnh = '{5}', Trailer = '{6}', NgayPhatHanh = {7}, MoTa = N'{8}', TrangThai = {9} 
                WHERE MaPhim = {10}",
                        tenPhim, theLoai, thoiLuong, daoDien, quocGia, hinhAnh, trailer, ngayPhatHanh, moTa, trangThai, hdMaPhim.Value);
                }

                // 3. Thực thi SQL
                if (DBAccess.xuLy(sql))
                {
                    LoadDanhSachPhim(); // Load lại dữ liệu lên bảng
                    hdMaPhim.Value = ""; // Reset hidden field
                    ClientScript.RegisterStartupScript(this.GetType(), "Alert", "alert('Lưu dữ liệu phim thành công!');", true);
                }
                else
                {
                    // Nếu lệnh SQL chạy thất bại (Ví dụ: Trùng mã, lỗi khóa ngoại...)
                    ClientScript.RegisterStartupScript(this.GetType(), "Alert", "alert('Lưu thất bại! Dữ liệu không hợp lệ hoặc lỗi Database.'); openModal();", true);
                }
            }
            catch (Exception ex)
            {
                // Bắt lỗi hệ thống (Ví dụ mất kết nối CSDL) và in ra màn hình
                ClientScript.RegisterStartupScript(this.GetType(), "Alert", "alert('Lỗi CSDL: " + ex.Message + "'); openModal();", true);
            }
        }

        // Bấm nút "Sửa" trên bảng
        protected void btnEdit_Click(object sender, EventArgs e)
        {
            string id = ((LinkButton)sender).CommandArgument;
            hdMaPhim.Value = id;

            DataTable dt = DBAccess.docDTable("SELECT * FROM Phim WHERE MaPhim = " + id);

            if (dt.Rows.Count > 0)
            {
                DataRow dr = dt.Rows[0];
                txtTenPhim.Text = dr["TenPhim"].ToString();
                txtTheLoai.Text = dr["TheLoai"].ToString();
                txtThoiLuong.Text = dr["ThoiLuong"].ToString();
                txtDaoDien.Text = dr["DaoDien"].ToString();
                txtQuocGia.Text = dr["QuocGia"].ToString();
                txtHinhAnh.Text = dr["HinhAnh"].ToString();
                txtTrailer.Text = dr["Trailer"].ToString();
                txtMoTa.Text = dr["MoTa"].ToString();
                ddlTrangThai.SelectedValue = dr["TrangThai"].ToString();

                if (dr["NgayPhatHanh"] != DBNull.Value)
                {
                    txtNgayPhatHanh.Text = Convert.ToDateTime(dr["NgayPhatHanh"]).ToString("yyyy-MM-dd");
                }

                ltrModalTitle.Text = "CẬP NHẬT PHIM: " + dr["TenPhim"].ToString().ToUpper();
                ClientScript.RegisterStartupScript(this.GetType(), "Pop", "openModal();", true);
            }
        }

        // Bấm nút "Xóa" trên bảng
        protected void btnDelete_Click(object sender, EventArgs e)
        {
            string id = ((LinkButton)sender).CommandArgument;

            // Xóa phim (Nếu phim này đã có Suất Chiếu thì SQL có thể báo lỗi Constraint. 
            // Bạn có thể xử lý xóa Suất chiếu trước hoặc chỉ dùng tính năng "Đổi trạng thái về Ngưng chiếu" thay vì xóa)
            string sql = "DELETE FROM Phim WHERE MaPhim = " + id;

            if (DBAccess.xuLy(sql))
            {
                LoadDanhSachPhim();
                Response.Write("<script>alert('Đã xóa bộ phim khỏi hệ thống!');</script>");
            }
            else
            {
                Response.Write("<script>alert('Không thể xóa! Phim này đang được sử dụng trong các Suất chiếu.');</script>");
            }
        }
    }
}