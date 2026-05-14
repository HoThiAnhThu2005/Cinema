<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="DangKy.aspx.cs" Inherits="DoAn.Client.DangKy" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Đăng Ký</title>

    <!-- Bootstrap -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css"
        rel="stylesheet" />

    <!-- Font Awesome -->
    <link rel="stylesheet"
        href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css" />
</head>

<body>

    <form id="form1" runat="server">

        <div class="container py-5">

            <div class="row">

                <div class="col-lg-8 mx-auto">

                    <div class="card shadow border-0 rounded-4">

                        <div class="card-body p-5">

                            <!-- TITLE -->
                            <div class="text-center mb-4">

                                <h2 class="fw-bold text-uppercase">Đăng ký tài khoản
                                   
                                    <span class="text-primary">DZCinema</span>
                                </h2>

                                <p class="mt-3">
                                    Bạn đã có tài khoản?
                                   
                                    <a href='<%= ResolveUrl("~/Client/DangNhap.aspx") %>'
                                        class="text-decoration-none fw-bold">Đăng nhập tại đây
                                    </a>
                                </p>

                            </div>

                            <!-- FORM -->
                            <div class="row g-3">

                                <div class="col-md-6">

                                    <label class="form-label fw-bold">
                                        Họ và tên
                                   
                                    </label>

                                    <asp:TextBox ID="txtHoTen"
                                        runat="server"
                                        CssClass="form-control"
                                        placeholder="Nhập họ và tên">
                                    </asp:TextBox>

                                </div>

                                <div class="col-md-6">

                                    <label class="form-label fw-bold">
                                        Email
                                   
                                    </label>

                                    <asp:TextBox ID="txtEmail"
                                        runat="server"
                                        TextMode="Email"
                                        CssClass="form-control"
                                        placeholder="Nhập email">
                                    </asp:TextBox>

                                </div>

                                <div class="col-md-4">

                                    <label class="form-label fw-bold">
                                        Số điện thoại
                                   
                                    </label>

                                    <asp:TextBox ID="txtSoDienThoai"
                                        runat="server"
                                        CssClass="form-control">
                                    </asp:TextBox>

                                </div>

                                <div class="col-md-4">

                                    <label class="form-label fw-bold">
                                        Số CCCD
                                   
                                    </label>

                                    <asp:TextBox ID="txtCCCD"
                                        runat="server"
                                        CssClass="form-control">
                                    </asp:TextBox>

                                </div>

                                <div class="col-md-4">

                                    <label class="form-label fw-bold">
                                        Ngày sinh
                                   
                                    </label>

                                    <asp:TextBox ID="txtNgaySinh"
                                        runat="server"
                                        TextMode="Date"
                                        CssClass="form-control">
                                    </asp:TextBox>

                                </div>

                                <div class="col-md-6">

                                    <label class="form-label fw-bold">
                                        Mật khẩu
                                   
                                    </label>

                                    <div class="input-group">

                                        <asp:TextBox ID="txtMatKhau"
                                            runat="server"
                                            TextMode="Password"
                                            CssClass="form-control">
                                        </asp:TextBox>

                                        <span class="input-group-text bg-white">
                                            <i class="fa-solid fa-eye"></i>
                                        </span>

                                    </div>

                                </div>

                                <div class="col-md-6">

                                    <label class="form-label fw-bold">
                                        Nhập lại mật khẩu
                                   
                                    </label>

                                    <div class="input-group">

                                        <asp:TextBox ID="txtNhapLaiMatKhau"
                                            runat="server"
                                            TextMode="Password"
                                            CssClass="form-control">
                                        </asp:TextBox>

                                        <span class="input-group-text bg-white">
                                            <i class="fa-solid fa-eye"></i>
                                        </span>

                                    </div>

                                </div>

                                <!-- CHECKBOX -->
                                <div class="col-12 mt-3">

                                    

                                        <asp:CheckBox ID="chkDongY"
                                            runat="server"
                                            CssClass="form-check-input" 
                                            OnClick="chkDongY_Click" />
                                            
                                        <label class="form-check-label ms-2">
                                            Tôi đồng ý điều khoản sử dụng của DZCinema
                                       
                                        </label>

                                    

                                </div>

                                <!-- BUTTON -->
                                <div class="col-12 mt-4">

                                    <div class="d-grid">

                                        <asp:Button ID="btnDangKy"
                                            runat="server"
                                            Text="Đăng Ký"
                                            CssClass="btn btn-success btn-lg fw-bold" 
                                            OnClick="btnDangKy_Click" 
                                            />
                                            
                                    </div>

                                </div>

                                <!-- LABEL THÔNG BÁO -->
                                <div class="col-12">

                                    <asp:Label ID="lblThongBao" runat="server">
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
