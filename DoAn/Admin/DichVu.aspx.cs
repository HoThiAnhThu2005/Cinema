using System;
using System.Data;
using System.Web.UI.WebControls;
using DoAn;

namespace DoAn.Admin
{
    public partial class DichVu : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack) LoadData();
        }

        private void LoadData()
        {
            rptDichVu.DataSource = DBAccess.docDTable("SELECT * FROM DichVu ORDER BY MaDichVu DESC");
            rptDichVu.DataBind();
        }

        protected void btnLuu_Click(object sender, EventArgs e)
        {
            string ten = txtTenDichVu.Text.Trim();
            string hinh = txtHinhAnh.Text.Trim();
            string gia = txtGiaDichVu.Text.Trim();
            string mota = txtMoTa.Text.Trim();
            string status = ddlTinhTrang.SelectedValue;

            string sql = "";
            if (string.IsNullOrEmpty(hdMaDichVu.Value))
                sql = string.Format("INSERT INTO DichVu (TenDichVu, HinhAnh, GiaDichVu, MoTa, TrangThai) VALUES (N'{0}', '{1}', {2}, N'{3}', {4})", ten, hinh, gia, mota, status);
            else
                sql = string.Format("UPDATE DichVu SET TenDichVu=N'{0}', HinhAnh='{1}', GiaDichVu={2}, MoTa=N'{3}', TrangThai={4} WHERE MaDichVu={5}", ten, hinh, gia, mota, status, hdMaDichVu.Value);

            if (DBAccess.xuLy(sql))
            {
                hdMaDichVu.Value = "";
                txtTenDichVu.Text = txtHinhAnh.Text = txtGiaDichVu.Text = txtMoTa.Text = "";
                ltrTitle.Text = "THÊM DỊCH VỤ";
                LoadData();
            }
        }

        protected void btnEdit_Click(object sender, EventArgs e)
        {
            string id = ((LinkButton)sender).CommandArgument;
            hdMaDichVu.Value = id;
            DataTable dt = DBAccess.docDTable("SELECT * FROM DichVu WHERE MaDichVu = " + id);
            if (dt.Rows.Count > 0)
            {
                txtTenDichVu.Text = dt.Rows[0]["TenDichVu"].ToString();
                txtHinhAnh.Text = dt.Rows[0]["HinhAnh"].ToString();
                txtGiaDichVu.Text = Convert.ToDecimal(dt.Rows[0]["GiaDichVu"]).ToString("0");
                txtMoTa.Text = dt.Rows[0]["MoTa"].ToString();
                ddlTinhTrang.SelectedValue = dt.Rows[0]["TrangThai"].ToString();
                ltrTitle.Text = "SỬA DỊCH VỤ: " + dt.Rows[0]["TenDichVu"].ToString();
            }
        }

        protected void btnDelete_Click(object sender, EventArgs e)
        {
            string id = ((LinkButton)sender).CommandArgument;
            DBAccess.xuLy("DELETE FROM DichVu WHERE MaDichVu = " + id);
            LoadData();
        }
    }
}