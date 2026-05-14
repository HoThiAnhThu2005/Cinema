using System;
using DoAn;

namespace DoAn.Client
{
    public partial class BaiViet : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                // Lấy toàn bộ bài viết cho Repeater chính
                string sql1 = "SELECT * FROM BaiViet ORDER BY NgayDang DESC";
                Repeater1.DataSource = DBAccess.docDTable(sql1);
                Repeater1.DataBind();

                // Lấy Top 5 bài viết mới nhất cho cột bên phải (Repeater2)
                string sql2 = "SELECT TOP 5 * FROM BaiViet ORDER BY NgayDang DESC";
                Repeater2.DataSource = DBAccess.docDTable(sql2);
                Repeater2.DataBind();
            }
        }
    }
}