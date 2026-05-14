<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="DangNhap.aspx.cs" Inherits="DoAn.Client.DangNhap" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Đăng Nhập</title>

    <!-- Bootstrap -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css"
        rel="stylesheet" />

    <!-- Font Awesome -->
    <link rel="stylesheet"
        href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css" />

</head>

<body style="background-color: #f4f6f9;">

    <form id="form1" runat="server">

        <div class="container py-5">

            <div class="row justify-content-center">

                <div class="col-lg-5">

                    <div class="card shadow border-0 rounded-4">

                        <div class="card-body p-5">

                            <!-- TITLE -->
                            <div class="text-center mb-4">

                                <h2 class="text-uppercase fw-bold">Đăng Nhập
                                   
                                    <span class="text-primary">DZCinema
                                    </span>
                                </h2>

                                <p class="mt-3">
                                    Bạn chưa có tài khoản?

                                   

                                    <a href='<%= ResolveUrl("~/Client/DangKy.aspx") %>'
                                        class="fw-bold text-decoration-none">Đăng ký ngay

                                    </a>

                                </p>

                            </div>

                            <!-- LOGIN GOOGLE -->
                            <div class="d-grid mb-4">

                                <asp:Button ID="btnGoogle"
                                    runat="server"
                                    Text="Đăng nhập bằng Google"
                                    CssClass="btn btn-light border shadow-sm" />

                            </div>

                            <!-- SEPARATOR -->
                            <div class="text-center mb-4 position-relative">

                                <hr />

                                <span class="bg-white px-3 position-absolute top-50 start-50 translate-middle">OR
                                </span>

                            </div>

                            <!-- FORM -->
                            <div class="row g-3">

                                <!-- EMAIL -->
                                <div class="col-12">

                                    <label class="form-label fw-bold">
                                        Email
                                   
                                    </label>

                                    <div class="input-group">

                                        <span class="input-group-text bg-transparent">
                                            <i class="fa-solid fa-envelope"></i>
                                        </span>

                                        <asp:TextBox ID="txtEmail"
                                            runat="server"
                                            TextMode="Email"
                                            CssClass="form-control border-start-0"
                                            placeholder="Nhập email">
                                        </asp:TextBox>

                                    </div>

                                </div>

                                <!-- PASSWORD -->
                                <div class="col-12">

                                    <label class="form-label fw-bold">
                                        Mật khẩu
                                   
                                    </label>

                                    <div class="input-group">

                                        <span class="input-group-text bg-transparent">
                                            <i class="fa-solid fa-lock"></i>
                                        </span>

                                        <asp:TextBox ID="txtMatKhau"
                                            runat="server"
                                            TextMode="Password"
                                            CssClass="form-control border-start-0"
                                            placeholder="Nhập mật khẩu">
                                        </asp:TextBox>

                                    </div>

                                </div>

                                <!-- QUÊN MK -->
                                <div class="col-12 text-end">

                                    <a href='<%= ResolveUrl("~/Client/QuenMatKhau.aspx") %>'
                                        class="text-decoration-none">Quên mật khẩu?

                                    </a>

                                </div>

                                <!-- BUTTON -->
                                <div class="col-12 mt-3">

                                    <div class="d-grid">

                                       <asp:Button ID="btnDangNhap"
                                            runat="server"
                                            Text="Đăng Nhập"
                                            CssClass="btn btn-success btn-lg fw-bold" 
                                            OnClick="btnDangNhap_Click" />

                                    </div>

                                </div>

                                <!-- THÔNG BÁO -->
                                <div class="col-12">

                                    <asp:Label ID="lblThongBao"
                                        runat="server"
                                        CssClass="alert alert-danger d-block text-center fw-bold">
                                    </asp:Label>

                                </div>

                            </div>

                        </div>

                    </div>

                </div>

            </div>

        </div>

    </form>

</body>

</html>
