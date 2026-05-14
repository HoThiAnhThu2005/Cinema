using System;
using System.Data;
using System.Web.UI;
using System.Web.UI.WebControls;
using DoAn;

namespace DoAn.Admin
{
    public partial class SuatChieu : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadData();
                LoadDropdowns();
            }
        }

        private void LoadDropdowns()
        {
            // Load danh sách Phim vào Dropdown
            ddlPhim.DataSource = DBAccess.docDTable("SELECT MaPhim, TenPhim FROM Phim WHERE TrangThai <> 0");
            ddlPhim.DataTextField = "TenPhim";
            ddlPhim.DataValueField = "MaPhim";
            ddlPhim.DataBind();
            ddlPhim.Items.Insert(0, new ListItem("-- Chọn phim --", ""));

            // Load danh sách Phòng vào Dropdown
            ddlPhong.DataSource = DBAccess.docDTable("SELECT MaPhong, TenPhong FROM PhongChieu WHERE TrangThai = 1");
            ddlPhong.DataTextField = "TenPhong";
            ddlPhong.DataValueField = "MaPhong";
            ddlPhong.DataBind();
            ddlPhong.Items.Insert(0, new ListItem("-- Chọn phòng --", ""));
        }

        private void LoadData()
        {
            string sql = @"SELECT sc.*, p.TenPhim, pc.TenPhong 
                           FROM SuatChieu sc 
                           JOIN Phim p ON sc.MaPhim = p.MaPhim 
                           JOIN PhongChieu pc ON sc.MaPhong = pc.MaPhong 
                           ORDER BY sc.NgayChieu DESC, sc.GioBatDau DESC";
            rptSuatChieu.DataSource = DBAccess.docDTable(sql);
            rptSuatChieu.DataBind();
        }

        protected void btnMoModalThem_Click(object sender, EventArgs e)
        {
            hdMaSuatChieu.Value = "";
            txtNgayChieu.Text = txtGioBD.Text = txtGioKT.Text = "";
            ddlPhim.SelectedIndex = 0;
            ddlPhong.SelectedIndex = 0;
            ltrModalTitle.Text = "THÊM SUẤT CHIẾU MỚI";
            ScriptManager.RegisterStartupScript(this, GetType(), "Pop", "openModal();", true);
        }

        protected void btnLuu_Click(object sender, EventArgs e)
        {
            string maPhim = ddlPhim.SelectedValue;
            string maPhong = ddlPhong.SelectedValue;
            string ngay = txtNgayChieu.Text;
            string gioBD = txtGioBD.Text;
            string gioKT = txtGioKT.Text;
            string trangThai = ddlTrangThai.SelectedValue;

            if (string.IsNullOrEmpty(maPhim) || string.IsNullOrEmpty(maPhong)) return;

            string sql = "";
            if (string.IsNullOrEmpty(hdMaSuatChieu.Value))
            {
                sql = string.Format(@"INSERT INTO SuatChieu (MaPhim, MaPhong, NgayChieu, GioBatDau, GioKetThuc, TrangThai) 
                                    VALUES ({0}, {1}, '{2}', '{3}', '{4}', {5})",
                                    maPhim, maPhong, ngay, gioBD, gioKT, trangThai);
            }
            else
            {
                sql = string.Format(@"UPDATE SuatChieu SET MaPhim={0}, MaPhong={1}, NgayChieu='{2}', 
                                    GioBatDau='{3}', GioKetThuc='{4}', TrangThai={5} WHERE MaSuatChieu={6}",
                                    maPhim, maPhong, ngay, gioBD, gioKT, trangThai, hdMaSuatChieu.Value);
            }

            if (DBAccess.xuLy(sql))
            {
                LoadData();
                Response.Write("<script>alert('Lưu suất chiếu thành công!');</script>");
            }
        }

        protected void btnEdit_Click(object sender, EventArgs e)
        {
            string id = ((LinkButton)sender).CommandArgument;
            hdMaSuatChieu.Value = id;

            DataTable dt = DBAccess.docDTable("SELECT * FROM SuatChieu WHERE MaSuatChieu = " + id);
            if (dt.Rows.Count > 0)
            {
                DataRow dr = dt.Rows[0];
                ddlPhim.SelectedValue = dr["MaPhim"].ToString();
                ddlPhong.SelectedValue = dr["MaPhong"].ToString();
                txtNgayChieu.Text = Convert.ToDateTime(dr["NgayChieu"]).ToString("yyyy-MM-dd");
                txtGioBD.Text = dr["GioBatDau"].ToString();
                txtGioKT.Text = dr["GioKetThuc"].ToString();
                ddlTrangThai.SelectedValue = dr["TrangThai"].ToString();

                ltrModalTitle.Text = "CẬP NHẬT SUẤT CHIẾU ID: " + id;
                ScriptManager.RegisterStartupScript(this, GetType(), "Pop", "openModal();", true);
            }
        }

        protected void btnDelete_Click(object sender, EventArgs e)
        {
            string id = ((LinkButton)sender).CommandArgument;
            if (DBAccess.xuLy("DELETE FROM SuatChieu WHERE MaSuatChieu = " + id))
            {
                LoadData();
            }
        }
    }
}