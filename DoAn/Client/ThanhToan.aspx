<%@ Page Language="C#" MasterPageFile="~/Client/Site.Master" AutoEventWireup="true" CodeBehind="ThanhToan.aspx.cs" Inherits="DoAn.Client.ThanhToan" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <div class="container py-5">
    
    <div class="row">

        <!-- THÔNG TIN ĐẶT VÉ -->
        <div class="col-lg-8 mb-4">

            <div class="card shadow border-0 rounded-4">

                <div class="card-header bg-dark text-white py-3 rounded-top-4">
                    <h3 class="mb-0 fw-bold">
                        <i class="fa-solid fa-film"></i> Thông Tin Đặt Vé
                    </h3>
                </div>

                <div class="card-body">

                    <!-- PHIM -->
                    <div class="row mb-4">

                        <div class="col-md-3 text-center">
                            <img src="https://cdn.galaxycine.vn/media/2025/5/9/yadang-500_1746783491666.jpg"
                                class="img-fluid rounded shadow"
                                style="height:250px; object-fit:cover;" />
                        </div>

                        <div class="col-md-9">

                            <h3 class="fw-bold text-danger mb-3">
                                Yadang: Ba Mặt Lật Kèo
                            </h3>

                            <table class="table table-bordered">

                                <tr>
                                    <th width="30%">Suất chiếu</th>
                                    <td>19:00 - Cinema 2</td>
                                </tr>

                                <tr>
                                    <th>Ngày chiếu</th>
                                    <td>01/07/2025</td>
                                </tr>

                                <tr>
                                    <th>Rạp</th>
                                    <td>DZCinema Đà Nẵng</td>
                                </tr>

                                <tr>
                                    <th>Ghế đã chọn</th>
                                    <td>
                                        <span class="badge bg-warning text-dark fs-6">
                                            G2
                                        </span>

                                        <span class="badge bg-warning text-dark fs-6">
                                            G3
                                        </span>

                                        <span class="badge bg-warning text-dark fs-6">
                                            G4
                                        </span>
                                    </td>
                                </tr>

                                <tr>
                                    <th>Giá vé</th>
                                    <td class="fw-bold text-danger">
                                        180.000 VNĐ
                                    </td>
                                </tr>

                            </table>

                        </div>

                    </div>

                    <!-- DỊCH VỤ -->
                    <h4 class="fw-bold mb-3">
                        <i class="fa-solid fa-burger"></i> Dịch Vụ Đi Kèm
                    </h4>

                    <table class="table table-striped table-bordered align-middle">

                        <thead class="table-dark">
                            <tr>
                                <th>Dịch vụ</th>
                                <th width="20%">Số lượng</th>
                                <th width="25%">Thành tiền</th>
                            </tr>
                        </thead>

                        <tbody>

                            <tr>
                                <td>Bắp Rang Bơ</td>
                                <td>1</td>
                                <td>45.000 VNĐ</td>
                            </tr>

                            <tr>
                                <td>Nước Ngọt Coca-Cola</td>
                                <td>2</td>
                                <td>40.000 VNĐ</td>
                            </tr>

                            <tr>
                                <td>Khoai Tây Chiên</td>
                                <td>1</td>
                                <td>35.000 VNĐ</td>
                            </tr>

                        </tbody>

                    </table>

                    <!-- GHI CHÚ -->
                    <div class="alert alert-info mt-4 mb-0">
                        <i class="fa-solid fa-circle-info"></i>
                        Vui lòng kiểm tra kỹ thông tin trước khi thanh toán.
                    </div>

                </div>

            </div>

        </div>

        <!-- THANH TOÁN -->
        <div class="col-lg-4">

            <div class="card shadow border-0 rounded-4 sticky-top"
                style="top:20px;">

                <div class="card-header bg-danger text-white py-3 rounded-top-4">

                    <h3 class="mb-0 fw-bold text-center">
                        <i class="fa-solid fa-credit-card"></i>
                        Thanh Toán
                    </h3>

                </div>

                <div class="card-body text-center">

                    <!-- TỔNG TIỀN -->
                    <div class="mb-4">

                        <h5 class="text-muted">
                            Tổng thanh toán
                        </h5>

                        <h1 class="fw-bold text-danger">
                            300.000 VNĐ
                        </h1>

                    </div>

                    <!-- QR -->
                    <div class="border rounded-4 p-3 bg-light mb-4">

                        <asp:Image ID="imgQR" runat="server" ImageUrl="~/Image/QR.jpg" CssClass="img-fluid" Style="max-width:250px;" />

                    </div>

                    <!-- THÔNG TIN CHUYỂN KHOẢN -->
                    <div class="text-start">

                        <div class="mb-2">
                            <strong>Ngân hàng:</strong> MB Bank
                        </div>

                        <div class="mb-2">
                            <strong>Số tài khoản:</strong> 123456789
                        </div>

                        <div class="mb-2">
                            <strong>Chủ tài khoản:</strong> DZCINEMA
                        </div>

                        <div class="mb-2">
                            <strong>Nội dung CK:</strong>
                            DZCINEMA001
                        </div>

                    </div>

                </div>

                <div class="card-footer bg-white border-0 pb-4">

                    <asp:Button ID="btnXacNhan"
                        runat="server"
                        Text="Xác Nhận Thanh Toán"
                        CssClass="btn btn-success w-100 btn-lg fw-bold" />

                </div>

            </div>

        </div>

    </div>

</div>
</asp:Content>

