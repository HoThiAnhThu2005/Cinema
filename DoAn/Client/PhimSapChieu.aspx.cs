using System;
using DoAn;

namespace DoAn.Client
{
    public partial class PhimSapChieu : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                // Lấy danh sách phim sắp chiếu, sắp xếp theo ngày phát hành gần nhất
                string sql = "SELECT * FROM Phim WHERE TrangThai = 1 ORDER BY NgayPhatHanh ASC";
                Repeater1.DataSource = DBAccess.docDTable(sql);
                Repeater1.DataBind();
            }
        }
    }
}