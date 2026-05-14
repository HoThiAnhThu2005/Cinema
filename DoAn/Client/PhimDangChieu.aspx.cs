using System;
using DoAn;

namespace DoAn.Client
{
    public partial class PhimDangChieu : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                // Lấy danh sách phim đang chiếu
                string sql = "SELECT * FROM Phim WHERE TrangThai = 2 ORDER BY MaPhim DESC";
                Repeater1.DataSource = DBAccess.docDTable(sql);
                Repeater1.DataBind();
            }
        }
    }
}