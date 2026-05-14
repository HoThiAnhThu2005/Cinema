using System;
using System.Collections.Generic;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using DoAn; 

namespace DoAn.Client
{
    public partial class TrangChu : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadPhimDangChieu();
                LoadPhimSapChieu();
            }
        }

        private void LoadPhimDangChieu()
        {
            // Lấy các phim có TrangThai = 2 (Đang chiếu)
            string sql = "SELECT TOP 8 MaPhim, TenPhim, HinhAnh, TheLoai FROM Phim WHERE TrangThai = 2 ORDER BY MaPhim DESC";
            DataTable dt = DBAccess.docDTable(sql);

            Repeater1.DataSource = dt;
            Repeater1.DataBind();
        }

        private void LoadPhimSapChieu()
        {
            // Lấy các phim có TrangThai = 1 (Sắp chiếu)
            // FORMAT(NgayPhatHanh, 'dd/MM/yyyy') để hiển thị ngày đẹp trên Badge
            string sql = "SELECT TOP 4 MaPhim, TenPhim, HinhAnh, TheLoai, FORMAT(NgayPhatHanh, 'dd/MM/yyyy') FROM Phim WHERE TrangThai = 1 ORDER BY NgayPhatHanh ASC";
            DataTable dt = DBAccess.docDTable(sql);

            Repeater2.DataSource = dt;
            Repeater2.DataBind();
        }
    }
}