using System;
using System.Text;
using System.Security.Cryptography;
using System.Data.SqlClient;
using System.Data;
using System.Configuration;

namespace DoAn
{
    public class DBAccess
{
    // 1. Hàm kết nối: Thay đổi Data Source và Initial Catalog cho đúng database DZCinema
    public static SqlConnection ketNoi()
    {
        SqlConnection con = new SqlConnection();
        // Bạn có thể viết cứng như mẫu của bạn hoặc lấy từ Web.config (khuyên dùng)
        con.ConnectionString = @"Data Source=(LocalDB)\MSSQLLocalDB;AttachDbFilename=D:\DoAn\DoAn\App_Data\DZCinema.mdf;Integrated Security=True";
        if (con.State == ConnectionState.Closed)
        {
            con.Open();
        }
        return con;
    }

    // 2. Xử lý INSERT, UPDATE, DELETE
    public static bool xuLy(string query)
    {
        try
        {
            using (SqlConnection con = ketNoi())
            {
                SqlCommand command = new SqlCommand(query, con);
                int result = command.ExecuteNonQuery();
                return result > 0;
            }
        }
        catch { return false; }
    }

    // 3. Xử lý SELECT trả về DataTable (Dùng để đổ dữ liệu vào Repeater, GridView)
    public static DataTable docDTable(string query)
    {
        DataTable dt = new DataTable();
        try
        {
            using (SqlConnection con = ketNoi())
            {
                SqlDataAdapter adapter = new SqlDataAdapter(query, con);
                adapter.Fill(dt);
            }
        }
        catch { }
        return dt;
    }

    // 4. Xử lý SELECT trả về giá trị đơn (Dùng để đếm vé, tính tổng doanh thu)
    public static object docGiaTriDon(string query)
    {
        try
        {
            using (SqlConnection con = ketNoi())
            {
                SqlCommand command = new SqlCommand(query, con);
                return command.ExecuteScalar();
            }
        }
        catch { return null; }
    }

    // 5. Hàm băm mật khẩu SHA256 (Dùng cho Đăng ký và Đăng nhập)
    public static string Hash(string input)
    {
        using (SHA256 sha = SHA256.Create())
        {
            var bytes = sha.ComputeHash(Encoding.UTF8.GetBytes(input));
            return Convert.ToBase64String(bytes);
        }
    }
}
}