using System;
using System.Data;
using System.Web.UI;
using System.Web.UI.WebControls;
using DoAn;

namespace DoAn.Admin
{
    public partial class PhongChieu : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadData();
            }
        }

        private void LoadData()
        {
            rptPhongChieu.DataSource = DBAccess.docDTable("SELECT * FROM PhongChieu ORDER BY MaPhong DESC");
            rptPhongChieu.DataBind();
        }

        protected void btnMoThem_Click(object sender, EventArgs e)
        {
            hdMaPhong.Value = "";
            txtTenPhong.Text = txtHangDoc.Text = txtHangNgang.Text = "";
            ltrTitle.Text = "THÊM PHÒNG CHIẾU MỚI";
            ScriptManager.RegisterStartupScript(this, GetType(), "Pop", "openModal();", true);
        }

        protected void btnLuu_Click(object sender, EventArgs e)
        {
            string ten = txtTenPhong.Text.Trim();
            string doc = txtHangDoc.Text;
            string ngang = txtHangNgang.Text;
            string status = ddlTrangThai.SelectedValue;

            if (string.IsNullOrEmpty(ten)) return;

            string sql = "";
            if (string.IsNullOrEmpty(hdMaPhong.Value))
            {
                sql = string.Format("INSERT INTO PhongChieu (TenPhong, HangDoc, HangNgang, TrangThai) VALUES (N'{0}', {1}, {2}, {3})",
                                    ten, doc, ngang, status);
            }
            else
            {
                sql = string.Format("UPDATE PhongChieu SET TenPhong=N'{0}', HangDoc={1}, HangNgang={2}, TrangThai={3} WHERE MaPhong={4}",
                                    ten, doc, ngang, status, hdMaPhong.Value);
            }

            if (DBAccess.xuLy(sql))
            {
                LoadData();
                Response.Write("<script>alert('Lưu thành công!');</script>");
            }
        }

        protected void btnEdit_Click(object sender, EventArgs e)
        {
            string id = ((LinkButton)sender).CommandArgument;
            hdMaPhong.Value = id;

            DataTable dt = DBAccess.docDTable("SELECT * FROM PhongChieu WHERE MaPhong = " + id);
            if (dt.Rows.Count > 0)
            {
                txtTenPhong.Text = dt.Rows[0]["TenPhong"].ToString();
                txtHangDoc.Text = dt.Rows[0]["HangDoc"].ToString();
                txtHangNgang.Text = dt.Rows[0]["HangNgang"].ToString();
                ddlTrangThai.SelectedValue = dt.Rows[0]["TrangThai"].ToString();
                ltrTitle.Text = "CẬP NHẬT PHÒNG: " + dt.Rows[0]["TenPhong"].ToString();
                ScriptManager.RegisterStartupScript(this, GetType(), "Pop", "openModal();", true);
            }
        }

        protected void btnDelete_Click(object sender, EventArgs e)
        {
            string id = ((LinkButton)sender).CommandArgument;
            // Xóa ghế trước để tránh lỗi khóa ngoại, sau đó xóa phòng
            DBAccess.xuLy("DELETE FROM Ghe WHERE MaPhong = " + id);
            if (DBAccess.xuLy("DELETE FROM PhongChieu WHERE MaPhong = " + id))
            {
                LoadData();
                Response.Write("<script>alert('Đã xóa phòng và các ghế liên quan!');</script>");
            }
        }

        // CHỨC NĂNG TẠO GHẾ TỰ ĐỘNG
        protected void btnAutoGhe_Click(object sender, EventArgs e)
        {
            string id = ((LinkButton)sender).CommandArgument;
            DataTable dt = DBAccess.docDTable("SELECT HangDoc, HangNgang FROM PhongChieu WHERE MaPhong = " + id);

            if (dt.Rows.Count > 0)
            {
                int hangDoc = Convert.ToInt32(dt.Rows[0]["HangDoc"]);
                int hangNgang = Convert.ToInt32(dt.Rows[0]["HangNgang"]);

                // Xóa ghế cũ nếu có để tạo lại từ đầu
                DBAccess.xuLy("DELETE FROM Ghe WHERE MaPhong = " + id);

                int count = 0;
                for (int i = 0; i < hangDoc; i++)
                {
                    char rowChar = (char)('A' + i);
                    for (int j = 1; j <= hangNgang; j++)
                    {
                        string tenGhe = rowChar.ToString() + j;
                        decimal giaGhe = 60000; // Bạn có thể tùy chỉnh giá theo hàng ghế tại đây

                        string sql = string.Format("INSERT INTO Ghe (TenGhe, GiaGhe, MaPhong, TrangThai) VALUES ('{0}', {1}, {2}, 1)",
                                                    tenGhe, giaGhe, id);
                        if (DBAccess.xuLy(sql)) count++;
                    }
                }
                Response.Write("<script>alert('Đã tạo thành công " + count + " ghế cho phòng này!');</script>");
            }
        }
    }
}