using System;
using System.Data;
using DoAn; // Đảm bảo sử dụng đúng namespace của bạn

namespace DoAn.Client
{
    public partial class ChiTietPhim : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                // Nhận mã phim từ thanh URL (Ví dụ: ChiTietPhim.aspx?MaPhim=5)
                string maPhim = Request.QueryString["MaPhim"];

                if (!string.IsNullOrEmpty(maPhim))
                {
                    LoadThongTinPhim(maPhim);
                    LoadSuatChieu(maPhim);
                }
                else
                {
                    // Nếu không có mã phim (người dùng gõ tay url), đuổi về trang chủ
                    Response.Redirect("TrangChu.aspx");
                }
            }
        }

        private void LoadThongTinPhim(string maPhim)
        {
            string sql = "SELECT * FROM Phim WHERE MaPhim = " + maPhim;
            DataTable dt = DBAccess.docDTable(sql);

            if (dt.Rows.Count > 0)
            {
                DataRow dr = dt.Rows[0];

                // Đổ dữ liệu hình ảnh và link trailer
                imgPoster.ImageUrl = dr["HinhAnh"].ToString();
                hlTrailer.NavigateUrl = dr["Trailer"].ToString();

                // Đổ dữ liệu văn bản
                ltrTenPhim.Text = dr["TenPhim"].ToString();
                ltrTheLoai.Text = dr["TheLoai"].ToString();
                ltrThoiLuong.Text = dr["ThoiLuong"].ToString();

                // Kiểm tra null cho cột Đạo diễn & Quốc gia (phòng hờ bạn thiết kế DB cho phép null)
                ltrDaoDien.Text = dr["DaoDien"] != DBNull.Value ? dr["DaoDien"].ToString() : "Đang cập nhật";
                ltrQuocGia.Text = dr["QuocGia"] != DBNull.Value ? dr["QuocGia"].ToString() : "Đang cập nhật";
                ltrMoTa.Text = dr["MoTa"].ToString();

                if (dr["NgayPhatHanh"] != DBNull.Value)
                {
                    ltrNgayPhatHanh.Text = Convert.ToDateTime(dr["NgayPhatHanh"]).ToString("dd/MM/yyyy");
                }
            }
            else
            {
                // Không tìm thấy phim trong CSDL
                Response.Redirect("TrangChu.aspx");
            }
        }

        private void LoadSuatChieu(string maPhim)
        {
            /* 
             * Truy vấn lấy các suất chiếu của phim này.
             * Điều kiện:
             * 1. Phải khớp MaPhim
             * 2. Trạng thái suất chiếu phải = 1 (Đang hiển thị)
             * 3. (Tuỳ chọn thực tế) NgayChieu >= Ngày hôm nay. Ở đây mình để lấy hết để bạn dễ test.
             */
            string sql = string.Format(@"
                SELECT sc.MaSuatChieu, sc.GioBatDau, sc.NgayChieu, pc.TenPhong 
                FROM SuatChieu sc
                JOIN PhongChieu pc ON sc.MaPhong = pc.MaPhong
                WHERE sc.MaPhim = {0} AND sc.TrangThai = 1 
                ORDER BY sc.NgayChieu ASC, sc.GioBatDau ASC", maPhim);

            DataTable dt = DBAccess.docDTable(sql);

            if (dt.Rows.Count > 0)
            {
                rptSuatChieu.DataSource = dt;
                rptSuatChieu.DataBind();
                lblKhongCoSuatChieu.Visible = false;
            }
            else
            {
                // Nếu phim chưa được Admin xếp lịch chiếu
                rptSuatChieu.Visible = false;
                lblKhongCoSuatChieu.Visible = true;
            }
        }
    }
}