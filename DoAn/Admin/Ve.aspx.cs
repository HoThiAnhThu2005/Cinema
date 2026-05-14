using System;
using System.Data;
using System.Text;
using System.Web.UI;
using System.Web.UI.WebControls;
using DoAn;

namespace DoAn.Admin
{
    public partial class Ve : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadDanhSachVe();
            }
        }

        private void LoadDanhSachVe()
        {
            // Truy vấn lấy dữ liệu gộp từ nhiều bảng
            string sql = @"
                SELECT v.MaVe, nd.HoTen, p.TenPhim, sc.GioBatDau, sc.NgayChieu, v.TongTien, v.NgayDat, v.TrangThai
                FROM Ve v
                LEFT JOIN NguoiDung nd ON v.MaNguoiDung = nd.MaNguoiDung
                JOIN SuatChieu sc ON v.MaSuatChieu = sc.MaSuatChieu
                JOIN Phim p ON sc.MaPhim = p.MaPhim
                ORDER BY v.NgayDat DESC";

            DataTable dt = DBAccess.docDTable(sql);
            rptVe.DataSource = dt;
            rptVe.DataBind();
        }

        // Khi Admin bấm nút "Xem/Sửa"
        protected void btnEdit_Click(object sender, EventArgs e)
        {
            string id = ((LinkButton)sender).CommandArgument;
            hdMaVe.Value = id;

            // 1. Lấy thông tin cơ bản của vé
            string sqlThongTin = string.Format(@"
                SELECT v.MaVe, nd.HoTen, p.TenPhim, sc.GioBatDau, sc.NgayChieu, pc.TenPhong, v.TongTien, v.NgayDat, v.TrangThai 
                FROM Ve v
                LEFT JOIN NguoiDung nd ON v.MaNguoiDung = nd.MaNguoiDung
                JOIN SuatChieu sc ON v.MaSuatChieu = sc.MaSuatChieu
                JOIN PhongChieu pc ON sc.MaPhong = pc.MaPhong
                JOIN Phim p ON sc.MaPhim = p.MaPhim
                WHERE v.MaVe = {0}", id);

            DataTable dt = DBAccess.docDTable(sqlThongTin);

            if (dt.Rows.Count > 0)
            {
                DataRow dr = dt.Rows[0];
                ltrMaVeModal.Text = "DZ" + dr["MaVe"].ToString();
                txtKhachHang.Text = dr["HoTen"].ToString();
                txtSuatChieu.Text = string.Format("{0} | {1:dd/MM/yyyy} | {2}", dr["GioBatDau"], dr["NgayChieu"], dr["TenPhong"]);
                txtGiaVe.Text = Convert.ToDecimal(dr["TongTien"]).ToString("0,0") + " VNĐ";
                txtNgayDat.Text = Convert.ToDateTime(dr["NgayDat"]).ToString("dd/MM/yyyy HH:mm:ss");
                ddlTrangThai.SelectedValue = dr["TrangThai"].ToString();

                // 2. Lấy danh sách Ghế đã đặt của vé này
                string sqlGhe = "SELECT g.TenGhe FROM ChiTietGhe ctg JOIN Ghe g ON ctg.MaGhe = g.MaGhe WHERE ctg.MaVe = " + id;
                DataTable dtGhe = DBAccess.docDTable(sqlGhe);

                StringBuilder sbGhe = new StringBuilder();
                foreach (DataRow r in dtGhe.Rows)
                {
                    sbGhe.Append(r["TenGhe"].ToString() + ", ");
                }

                // Cắt dấu phẩy cuối cùng
                string strGhe = sbGhe.ToString();
                if (strGhe.Length > 2) strGhe = strGhe.Substring(0, strGhe.Length - 2);
                txtGhe.Text = strGhe;

                // Mở modal
                ScriptManager.RegisterStartupScript(this, GetType(), "Pop", "openModal();", true);
            }
        }

        // Cập nhật trạng thái Vé (Thanh toán / Hủy vé)
        protected void btnCapNhat_Click(object sender, EventArgs e)
        {
            if (string.IsNullOrEmpty(hdMaVe.Value)) return;

            string id = hdMaVe.Value;
            string trangThai = ddlTrangThai.SelectedValue;

            string sql = "UPDATE Ve SET TrangThai = " + trangThai + " WHERE MaVe = " + id;

            if (DBAccess.xuLy(sql))
            {
                /* Lưu ý: Nếu Admin chọn trạng thái là "2" (Đã hủy), sơ đồ ghế sẽ tự động giải phóng ghế đó
                   vì trong trang DatVe.aspx.cs, chúng ta chỉ coi ghế đã bán nếu TrangThai IN (0, 1) */
                LoadDanhSachVe();
                Response.Write("<script>alert('Cập nhật trạng thái vé thành công!');</script>");
            }
        }

        // Xóa vé hoàn toàn
        protected void btnDelete_Click(object sender, EventArgs e)
        {
            string id = ((LinkButton)sender).CommandArgument;

            // Để tránh lỗi FK Constraints (ràng buộc khóa ngoại), ta phải xóa dữ liệu ở bảng con trước
            // 1. Xóa các Dịch vụ đi kèm của vé
            DBAccess.xuLy("DELETE FROM ChiTietDichVu WHERE MaVe = " + id);

            // 2. Xóa các Ghế của vé
            DBAccess.xuLy("DELETE FROM ChiTietGhe WHERE MaVe = " + id);

            // 3. Xóa Vé ở bảng cha
            if (DBAccess.xuLy("DELETE FROM Ve WHERE MaVe = " + id))
            {
                LoadDanhSachVe();
                Response.Write("<script>alert('Đã xóa vé và toàn bộ dữ liệu đi kèm thành công!');</script>");
            }
        }
    }
}