using System;
using System.Data;
using DoAn; 

namespace DoAn.Admin
{
    public partial class Dashboard : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadThongKe();
            }
        }

        private void LoadThongKe()
        {
            // 1. Tổng doanh thu (Chỉ tính những vé Đã thanh toán: TrangThai = 1)
            object dt = DBAccess.docGiaTriDon("SELECT SUM(TongTien) FROM Ve WHERE TrangThai = 1");
            lblTongDoanhThu.Text = (dt != DBNull.Value && dt != null) ? Convert.ToDecimal(dt).ToString("0,0") + " VNĐ" : "0 VNĐ";

            // 2. Tổng Phim trong hệ thống
            lblTongPhim.Text = DBAccess.docGiaTriDon("SELECT COUNT(*) FROM Phim")?.ToString() ?? "0";

            // 3. Tổng vé đã bán (TrangThai = 1)
            lblTongVe.Text = DBAccess.docGiaTriDon("SELECT COUNT(*) FROM Ve WHERE TrangThai = 1")?.ToString() ?? "0";

            // 4. Tổng số phòng chiếu đang hoạt động
            lblTongPhong.Text = DBAccess.docGiaTriDon("SELECT COUNT(*) FROM PhongChieu WHERE TrangThai = 1")?.ToString() ?? "0";
        }
    }
}