using System;
using System.Data;
using System.Text;
using System.Web.UI;
using DoAn;

namespace DoAn.Client
{
    public partial class DatVe : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                // Kiểm tra đăng nhập
                if (Session["MaNguoiDung"] == null)
                {
                    Response.Write("<script>alert('Vui lòng đăng nhập để đặt vé!'); window.location='DangNhap.aspx';</script>");
                    return;
                }

                string maSuatChieu = Request.QueryString["MaSuatChieu"];
                if (string.IsNullOrEmpty(maSuatChieu))
                {
                    Response.Redirect("TrangChu.aspx");
                    return;
                }

                hdMaSuatChieu.Value = maSuatChieu;
                LoadThongTinSuatChieu(maSuatChieu);
                LoadDichVu();
            }
        }

        private void LoadThongTinSuatChieu(string maSuatChieu)
        {
            string sql = @"SELECT sc.MaPhong, sc.NgayChieu, sc.GioBatDau, p.TenPhim, pc.TenPhong 
                           FROM SuatChieu sc 
                           JOIN Phim p ON sc.MaPhim = p.MaPhim 
                           JOIN PhongChieu pc ON sc.MaPhong = pc.MaPhong 
                           WHERE sc.MaSuatChieu = " + maSuatChieu;

            DataTable dt = DBAccess.docDTable(sql);
            if (dt.Rows.Count > 0)
            {
                DataRow dr = dt.Rows[0];
                ltrTenPhim.Text = dr["TenPhim"].ToString();
                ltrThongTinSuat.Text = string.Format("{0} | {1}", dr["GioBatDau"].ToString(), Convert.ToDateTime(dr["NgayChieu"]).ToString("dd/MM/yyyy"));
                ltrTenPhong.Text = dr["TenPhong"].ToString();

                string maPhong = dr["MaPhong"].ToString();
                VeSoDoGhe(maPhong, maSuatChieu);
            }
            else
            {
                Response.Redirect("TrangChu.aspx");
            }
        }

        private void VeSoDoGhe(string maPhong, string maSuatChieu)
        {
            // 1. Lấy danh sách tất cả các ghế của phòng
            string sqlGhe = "SELECT MaGhe, TenGhe, GiaGhe, TrangThai FROM Ghe WHERE MaPhong = " + maPhong + " ORDER BY TenGhe ASC";
            DataTable dtGhe = DBAccess.docDTable(sqlGhe);

            // 2. Lấy danh sách các ghế ĐÃ ĐẶT trong suất chiếu này (Vé có TrangThai = 0 hoặc 1)
            string sqlGheDaDat = @"SELECT ctg.MaGhe 
                                   FROM ChiTietGhe ctg 
                                   JOIN Ve v ON ctg.MaVe = v.MaVe 
                                   WHERE v.MaSuatChieu = " + maSuatChieu + " AND v.TrangThai IN (0, 1)";
            DataTable dtDaDat = DBAccess.docDTable(sqlGheDaDat);

            StringBuilder html = new StringBuilder();
            html.Append("<div style='display: grid; grid-template-columns: repeat(auto-fit, minmax(45px, 1fr)); gap: 5px; max-width: 600px;'>");

            foreach (DataRow row in dtGhe.Rows)
            {
                string idGhe = row["MaGhe"].ToString();
                string tenGhe = row["TenGhe"].ToString();
                double giaGhe = Convert.ToDouble(row["GiaGhe"]);
                string status = row["TrangThai"].ToString(); // 1: Hoạt động, 0: Hỏng

                // Kiểm tra ghế hỏng
                if (status == "0")
                {
                    html.AppendFormat("<div class='seat seat-booked' title='Ghế hỏng'>{0}</div>", tenGhe);
                    continue;
                }

                // Kiểm tra ghế đã đặt
                bool isBooked = false;
                foreach (DataRow rBooked in dtDaDat.Rows)
                {
                    if (rBooked["MaGhe"].ToString() == idGhe)
                    {
                        isBooked = true;
                        break;
                    }
                }

                if (isBooked)
                {
                    // Ghế đã có người mua
                    html.AppendFormat("<div class='seat seat-booked' title='Đã bán'>{0}</div>", tenGhe);
                }
                else
                {
                    // Ghế trống -> Thêm sự kiện Click của JavaScript
                    html.AppendFormat("<div class='seat seat-available' onclick='selectSeat(this, {0}, \"{1}\", {2})' title='Giá: {3:0,0}đ'>{1}</div>",
                        idGhe, tenGhe, giaGhe, giaGhe);
                }
            }

            html.Append("</div>");
            ltrSoDoGhe.Text = html.ToString();
        }

        private void LoadDichVu()
        {
            string sql = "SELECT * FROM DichVu WHERE TrangThai = 1";
            rptDichVu.DataSource = DBAccess.docDTable(sql);
            rptDichVu.DataBind();
        }

        protected void btnTiepTuc_Click(object sender, EventArgs e)
        {
            // Lấy dữ liệu từ HiddenFields (do JS đưa vào)
            string danhSachGhe = hdGheDaChon.Value; // VD: "1,5,8"
            string jsonDichVu = hdDanhSachDichVu.Value; // VD: [{"id":"1","qty":2,"price":45000}]
            double tongTienGhe = Convert.ToDouble(hdTongTienGhe.Value);
            string maNguoiDung = Session["MaNguoiDung"].ToString();
            string maSuatChieu = hdMaSuatChieu.Value;

            // Xử lý tạo Vé tạm thời (Trạng thái = 0: Chưa thanh toán)
            // Lấy tổng tiền dịch vụ (Tạm tính ở server để an toàn)
            double tongTienDichVu = 0;
            // *Lưu ý: Để đơn giản hóa trong WebForms, ta lưu tạm bằng JS total, thực tế nên Deserialize JSON.
            // Đoạn này ta tính tổng dựa trên client gửi lên, khi sang trang Thanh Toán ta sẽ query lại cho chính xác.

            // Insert bảng Vé
            string sqlInsertVe = string.Format("INSERT INTO Ve (MaNguoiDung, MaSuatChieu, TongTien, TrangThai) OUTPUT INSERTED.MaVe VALUES ({0}, {1}, {2}, 0)",
                                                maNguoiDung, maSuatChieu, tongTienGhe); // Tạm lưu tiền ghế, tí cộng tiền DV sau

            object objMaVe = DBAccess.docGiaTriDon(sqlInsertVe);
            if (objMaVe != null)
            {
                int maVe = Convert.ToInt32(objMaVe);

                // Insert bảng ChiTietGhe
                string[] arrGhe = danhSachGhe.Split(',');
                foreach (string idGhe in arrGhe)
                {
                    if (!string.IsNullOrEmpty(idGhe))
                    {
                        DBAccess.xuLy("INSERT INTO ChiTietGhe (MaVe, MaGhe) VALUES (" + maVe + ", " + idGhe + ")");
                    }
                }

                Session["DichVuDatMua"] = jsonDichVu;

                // Chuyển sang trang Thanh Toán kèm theo Mã Vé
                Response.Redirect("ThanhToan.aspx?MaVe=" + maVe);
            }
        }
    }
}