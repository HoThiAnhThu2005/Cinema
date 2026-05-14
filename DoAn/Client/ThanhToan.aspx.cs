using System;
using System.Data;
using System.Text;
using System.Web.UI;
using System.Web.Script.Serialization; // Dùng để parse JSON
using System.Collections.Generic;
using DoAn; // DB Access

namespace DoAn.Client
{
    public partial class ThanhToan : System.Web.UI.Page
    {
        // Class phụ trợ để map với chuỗi JSON Dịch vụ từ trang Đặt vé
        public class DichVuItem
        {
            public string id { get; set; }
            public int qty { get; set; }
            public decimal price { get; set; }
        }

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                // Bảo vệ an ninh, bắt buộc đăng nhập
                if (Session["MaNguoiDung"] == null)
                {
                    Response.Redirect("DangNhap.aspx");
                    return;
                }

                string maVe = Request.QueryString["MaVe"];
                if (string.IsNullOrEmpty(maVe))
                {
                    Response.Redirect("TrangChu.aspx");
                    return;
                }

                // Lưu mã vé vào ViewState để xài cho nút Xác nhận
                ViewState["MaVe"] = maVe;
                LoadThongTinVe(maVe);
            }
        }

        private void LoadThongTinVe(string maVe)
        {
            // 1. Lấy thông tin phim và suất chiếu
            string sqlThongTin = string.Format(@"
                SELECT v.TongTien, sc.GioBatDau, sc.NgayChieu, p.TenPhim, p.HinhAnh, pc.TenPhong 
                FROM Ve v
                JOIN SuatChieu sc ON v.MaSuatChieu = sc.MaSuatChieu
                JOIN Phim p ON sc.MaPhim = p.MaPhim
                JOIN PhongChieu pc ON sc.MaPhong = pc.MaPhong
                WHERE v.MaVe = {0}", maVe);

            DataTable dtThongTin = DBAccess.docDTable(sqlThongTin);
            if (dtThongTin.Rows.Count == 0) return;

            DataRow dr = dtThongTin.Rows[0];
            imgPhim.ImageUrl = dr["HinhAnh"].ToString();
            ltrTenPhim.Text = dr["TenPhim"].ToString();
            ltrSuatChieu.Text = dr["GioBatDau"].ToString() + " - " + dr["TenPhong"].ToString();
            ltrNgayChieu.Text = Convert.ToDateTime(dr["NgayChieu"]).ToString("dd/MM/yyyy");

            decimal tongTienGhe = Convert.ToDecimal(dr["TongTien"]);
            ltrGiaVe.Text = tongTienGhe.ToString("0,0") + " VNĐ";

            // 2. Lấy thông tin các ghế đã chọn trong Vé này
            string sqlGhe = "SELECT g.TenGhe FROM ChiTietGhe ctg JOIN Ghe g ON ctg.MaGhe = g.MaGhe WHERE ctg.MaVe = " + maVe;
            DataTable dtGhe = DBAccess.docDTable(sqlGhe);

            StringBuilder sbGhe = new StringBuilder();
            foreach (DataRow r in dtGhe.Rows)
            {
                sbGhe.AppendFormat("<span class='badge bg-warning text-dark fs-6 me-1'>{0}</span>", r["TenGhe"]);
            }
            ltrGhe.Text = sbGhe.ToString();

            // 3. Tính tiền dịch vụ (từ Session JSON truyền qua)
            decimal tongTienDichVu = 0;
            DataTable dtDichVuHienThi = new DataTable();
            dtDichVuHienThi.Columns.Add("TenDichVu");
            dtDichVuHienThi.Columns.Add("SoLuong");
            dtDichVuHienThi.Columns.Add("ThanhTien", typeof(decimal));

            if (Session["DichVuDatMua"] != null)
            {
                string jsonDichVu = Session["DichVuDatMua"].ToString();
                JavaScriptSerializer js = new JavaScriptSerializer();
                List<DichVuItem> lstDichVu = js.Deserialize<List<DichVuItem>>(jsonDichVu);

                if (lstDichVu != null && lstDichVu.Count > 0)
                {
                    foreach (var item in lstDichVu)
                    {
                        // Lấy tên dịch vụ từ DB để hiển thị cho an toàn
                        string tenDichVu = DBAccess.docGiaTriDon("SELECT TenDichVu FROM DichVu WHERE MaDichVu = " + item.id)?.ToString();
                        decimal thanhTien = item.price * item.qty;
                        tongTienDichVu += thanhTien;

                        dtDichVuHienThi.Rows.Add(tenDichVu, item.qty, thanhTien);
                    }
                    rptDichVuDaChon.DataSource = dtDichVuHienThi;
                    rptDichVuDaChon.DataBind();
                }
                else
                {
                    trKhongDichVu.Visible = true;
                }
            }
            else
            {
                trKhongDichVu.Visible = true;
            }

            // 4. Tổng tiền chốt sổ
            decimal tongThanhToan = tongTienGhe + tongTienDichVu;
            ViewState["TongTienChuaGiam"] = tongThanhToan; // Lưu lại để tính voucher
            ViewState["TongThanhToan"] = tongThanhToan;

            lblTongTien.Text = tongThanhToan.ToString("0,0") + " VNĐ";
            ltrNoiDungCK.Text = "DZ" + maVe + " " + Session["SoDienThoai"]; // Nội dung CK mẫu
        }

        protected void btnVoucher_Click(object sender, EventArgs e)
        {
            string maVoucher = txtVoucher.Text.Trim().ToUpper();
            decimal tongTienGoc = Convert.ToDecimal(ViewState["TongTienChuaGiam"]);
            decimal tienGiam = 0;

            // Giả lập logic voucher đơn giản (Thực tế bạn nên có bảng KhuyenMai/Voucher trong DB)
            if (maVoucher == "DZ10")
            {
                tienGiam = tongTienGoc * 0.1m; // Giảm 10%
                lblGiamGia.Text = "- " + tienGiam.ToString("0,0") + " VNĐ (Giảm 10%)";
                lblGiamGia.Visible = true;
            }
            else if (maVoucher == "DZ50K")
            {
                tienGiam = 50000; // Giảm thẳng 50k
                lblGiamGia.Text = "- 50,000 VNĐ";
                lblGiamGia.Visible = true;
            }
            else
            {
                ScriptManager.RegisterStartupScript(this, GetType(), "Alert", "alert('Mã voucher không hợp lệ hoặc đã hết hạn!');", true);
                lblGiamGia.Visible = false;
            }

            decimal tongSauGiam = tongTienGoc - tienGiam;
            if (tongSauGiam < 0) tongSauGiam = 0;

            ViewState["TongThanhToan"] = tongSauGiam;
            ViewState["MaVoucherApDung"] = maVoucher;
            lblTongTien.Text = tongSauGiam.ToString("0,0") + " VNĐ";
        }

        protected void btnXacNhan_Click(object sender, EventArgs e)
        {
            string maVe = ViewState["MaVe"].ToString();
            decimal tongThanhToanCuoiCung = Convert.ToDecimal(ViewState["TongThanhToan"]);
            string maVoucher = ViewState["MaVoucherApDung"]?.ToString();

            // 1. Cập nhật bảng Vé: Đổi trạng thái = 1 (Đã thanh toán), chốt Tổng tiền và Voucher
            string updateVeSql = string.Format(
                "UPDATE Ve SET TrangThai = 1, TongTien = {0}, MaVoucher = '{1}' WHERE MaVe = {2}",
                tongThanhToanCuoiCung, maVoucher, maVe);

            if (DBAccess.xuLy(updateVeSql))
            {
                // 2. Lưu Chi tiết Dịch Vụ vào DB (nếu có mua)
                if (Session["DichVuDatMua"] != null)
                {
                    string jsonDichVu = Session["DichVuDatMua"].ToString();
                    JavaScriptSerializer js = new JavaScriptSerializer();
                    List<DichVuItem> lstDichVu = js.Deserialize<List<DichVuItem>>(jsonDichVu);

                    if (lstDichVu != null)
                    {
                        foreach (var item in lstDichVu)
                        {
                            string insertDVSql = string.Format(
                                "INSERT INTO ChiTietDichVu (MaVe, MaDichVu, SoLuong, DonGia) VALUES ({0}, {1}, {2}, {3})",
                                maVe, item.id, item.qty, item.price);
                            DBAccess.xuLy(insertDVSql);
                        }
                    }
                }

                // Xóa Session dịch vụ để tránh lỗi nếu đặt vé khác
                Session.Remove("DichVuDatMua");

                // Thông báo thành công và chuyển về trang lịch sử mua vé hoặc trang chủ
                Response.Write("<script>alert('Thanh toán thành công! Cảm ơn bạn đã lựa chọn DZCinema.'); window.location='TrangChu.aspx';</script>");
            }
            else
            {
                Response.Write("<script>alert('Lỗi hệ thống khi thanh toán!');</script>");
            }
        }
    }
}