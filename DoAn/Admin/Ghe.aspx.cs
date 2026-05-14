using System;
using System.Data;
using System.Web.UI;
using System.Web.UI.WebControls;
using DoAn;

namespace DoAn.Admin
{
    public partial class Ghế : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadPhongDropdown();
                LoadData();
            }
        }

        private void LoadPhongDropdown()
        {
            DataTable dt = DBAccess.docDTable("SELECT MaPhong, TenPhong FROM PhongChieu WHERE TrangThai = 1");

            // Cho ddl nhập liệu
            ddlPhongChieu.DataSource = dt;
            ddlPhongChieu.DataTextField = "TenPhong";
            ddlPhongChieu.DataValueField = "MaPhong";
            ddlPhongChieu.DataBind();
            ddlPhongChieu.Items.Insert(0, new ListItem("-- Chọn phòng --", ""));

            // Cho ddl lọc danh sách
            ddlLocPhong.DataSource = dt;
            ddlLocPhong.DataTextField = "TenPhong";
            ddlLocPhong.DataValueField = "MaPhong";
            ddlLocPhong.DataBind();
            ddlLocPhong.Items.Insert(0, new ListItem("Tất cả phòng", "0"));
        }

        private void LoadData()
        {
            string filter = ddlLocPhong.SelectedValue != "0" ? " WHERE g.MaPhong = " + ddlLocPhong.SelectedValue : "";
            string sql = @"SELECT g.*, p.TenPhong 
                           FROM Ghe g JOIN PhongChieu p ON g.MaPhong = p.MaPhong " + filter +
                           " ORDER BY p.TenPhong ASC, g.TenGhe ASC";

            rptGhe.DataSource = DBAccess.docDTable(sql);
            rptGhe.DataBind();
        }

        protected void ddlLocPhong_SelectedIndexChanged(object sender, EventArgs e)
        {
            LoadData();
        }

        protected void btnLuu_Click(object sender, EventArgs e)
        {
            string ten = txtTenGhe.Text.Trim();
            string gia = txtGiaGhe.Text.Trim().Replace(",", "").Replace(".", "");
            string phong = ddlPhongChieu.SelectedValue;
            string status = ddlTinhTrang.SelectedValue;

            if (string.IsNullOrEmpty(ten) || string.IsNullOrEmpty(phong)) return;

            string sql = "";
            if (string.IsNullOrEmpty(hdMaGhe.Value))
            {
                sql = string.Format("INSERT INTO Ghe (TenGhe, GiaGhe, MaPhong, TrangThai) VALUES ('{0}', {1}, {2}, {3})",
                                    ten, gia, phong, status);
            }
            else
            {
                sql = string.Format("UPDATE Ghe SET TenGhe='{0}', GiaGhe={1}, MaPhong={2}, TrangThai={3} WHERE MaGhe={4}",
                                    ten, gia, phong, status, hdMaGhe.Value);
            }

            if (DBAccess.xuLy(sql))
            {
                hdMaGhe.Value = "";
                txtTenGhe.Text = txtGiaGhe.Text = "";
                ltrTitle.Text = "THÊM GHẾ MỚI";
                LoadData();
            }
        }

        protected void btnEdit_Click(object sender, EventArgs e)
        {
            string id = ((LinkButton)sender).CommandArgument;
            hdMaGhe.Value = id;

            DataTable dt = DBAccess.docDTable("SELECT * FROM Ghe WHERE MaGhe = " + id);
            if (dt.Rows.Count > 0)
            {
                txtTenGhe.Text = dt.Rows[0]["TenGhe"].ToString();
                txtGiaGhe.Text = Convert.ToDecimal(dt.Rows[0]["GiaGhe"]).ToString("0");
                ddlPhongChieu.SelectedValue = dt.Rows[0]["MaPhong"].ToString();
                ddlTinhTrang.SelectedValue = dt.Rows[0]["TrangThai"].ToString();
                ltrTitle.Text = "SỬA GHẾ: " + dt.Rows[0]["TenGhe"].ToString();
            }
        }

        protected void btnDelete_Click(object sender, EventArgs e)
        {
            string id = ((LinkButton)sender).CommandArgument;
            if (DBAccess.xuLy("DELETE FROM Ghe WHERE MaGhe = " + id))
            {
                LoadData();
            }
        }
    }
}