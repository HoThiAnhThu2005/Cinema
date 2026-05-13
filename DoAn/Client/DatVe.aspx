<%@ Page Language="C#" MasterPageFile="~/Client/Site.Master" AutoEventWireup="true" CodeBehind="DatVe.aspx.cs" Inherits="DoAn.Client.DatVe" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

    <div class="container mt-4">
        <div class="row">
            <div class="col-lg-12">
                <div class="card shadow-sm">
                    <div class="card-body">
                        <table class="table table-borderless table-hover text-center align-middle">
                            <tbody>
                                <tr>
                                    <th colspan="8" class="bg-dark text-light fs-4 p-3 rounded">MÀN HÌNH </th>
                                </tr>
                                <tr>
                                    <td colspan="8" class="py-4"></td>
                                </tr>

                                <!-- Hàng ghế -->
                                <tr>
                                    <td>
                                        <div class="border rounded p-2 bg-light shadow-sm">
                                            <div class="fw-bold text-secondary">A1 - 600₫</div>
                                            <i class="fa-solid fa-couch text-secondary mt-2"></i>
                                        </div>
                                    </td>

                                    <td>
                                        <div class="border rounded p-2 bg-light shadow-sm">
                                            <div class="fw-bold text-secondary">A2 - 750₫</div>
                                            <i class="fa-solid fa-couch text-secondary mt-2"></i>
                                        </div>
                                    </td>

                                    <td>
                                        <div class="border rounded p-2 bg-light shadow-sm">
                                            <div class="fw-bold text-secondary">A3 - 700₫</div>
                                            <i class="fa-solid fa-couch text-secondary mt-2"></i>
                                        </div>
                                    </td>

                                    <td>
                                        <div class="border rounded p-2 bg-light shadow-sm">
                                            <div class="fw-bold text-secondary">A4 - 500₫</div>
                                            <i class="fa-solid fa-couch text-secondary mt-2"></i>
                                        </div>
                                    </td>

                                    <td>
                                        <div class="border rounded p-2 bg-light shadow-sm">
                                            <div class="fw-bold text-secondary">A5 - 450₫</div>
                                            <i class="fa-solid fa-couch text-secondary mt-2"></i>
                                        </div>
                                    </td>

                                    <td>
                                        <div class="border rounded p-2 bg-light shadow-sm">
                                            <div class="fw-bold text-secondary">A6 - 550₫</div>
                                            <i class="fa-solid fa-couch text-secondary mt-2"></i>
                                        </div>
                                    </td>

                                    <td>
                                        <div class="border rounded p-2 bg-light shadow-sm">
                                            <div class="fw-bold text-secondary">A7 - 900₫</div>
                                            <i class="fa-solid fa-couch text-secondary mt-2"></i>
                                        </div>
                                    </td>

                                    <td>
                                        <div class="border rounded p-2 bg-light shadow-sm">
                                            <div class="fw-bold text-secondary">A8 - 750₫</div>
                                            <i class="fa-solid fa-couch text-secondary mt-2"></i>
                                        </div>
                                    </td>
                                </tr>

                                <!-- Copy thêm các hàng B,C,D,E,F,G,H,I tương tự -->
                            </tbody>
                        </table>
                    </div>
                </div>

                <!-- Chú thích -->
                <div class="p-2 rounded mt-2" style="background-color: #f97316;"></div>

                <div class="row my-3">
                    <div class="col-lg-6">
                        <div class="d-flex gap-4">
                            <div class="d-flex align-items-center">
                                <div class="rounded me-2" style="width: 20px; height: 20px; background: #d6d6d6;"></div>
                                <span>Ghế đã bán</span>
                            </div>

                            <div class="d-flex align-items-center">
                                <div class="rounded me-2" style="width: 20px; height: 20px; background: #f97316;"></div>
                                <span>Ghế đang chọn</span>
                            </div>
                        </div>
                    </div>
                </div>
            </div>

            <!-- DỊCH VỤ -->
            <div class="col-lg-6 mt-4">
                <div class="card border-top border-5 border-success shadow-sm">
                    <div class="card-body">
                        <h4 class="mb-3">Danh Sách Dịch Vụ</h4>

                        <!-- Item -->
                        <div class="card mb-3">
                            <div class="row g-0">
                                <div class="col-md-4">
                                    <img src="https://afamilycdn.com/Images/Uploaded/Share/2010/06/07/baprrang.jpg"
                                        class="img-fluid rounded-start"
                                        style="height: 180px; object-fit: cover;">
                                </div>

                                <div class="col-md-8">
                                    <div class="card-body">
                                        <h5 class="card-title">Bắp Rang Bơ</h5>
                                        <p class="card-text">
                                            Bắp rang bơ nóng hổi, giòn rụm, thơm lừng hương bơ.</p>

                                        <div class="d-flex justify-content-between align-items-center">
                                            <p class="fw-bold mb-0"> Giá: 45.000₫ </p>

                                            <asp:Button ID="btnThem1"
                                                runat="server"
                                                Text="Thêm dịch vụ"
                                                CssClass="btn btn-outline-primary" />
                                        </div>
                                    </div>
                                </div>

                            </div>
                        </div>

                        <!-- Item -->
                        <div class="card mb-3">
                            <div class="row g-0">
                                <div class="col-md-4">
                                    <img src="https://sonhawater.com/wp-content/uploads/2019/10/aquafina-355ml-new-2023.jpg"
                                        class="img-fluid rounded-start"
                                        style="height: 180px; object-fit: cover;">
                                </div>

                                <div class="col-md-8">
                                    <div class="card-body">
                                        <h5 class="card-title">Nước Suối Aquafina</h5>

                                        <p class="card-text">
                                            Chai nước suối tinh khiết 500ml.
                                        </p>

                                        <div class="d-flex justify-content-between align-items-center">

                                            <p class="fw-bold mb-0">
                                                Giá: 15.000₫
                                            </p>

                                            <asp:Button ID="btnThem2"
                                                runat="server"
                                                Text="Thêm dịch vụ"
                                                CssClass="btn btn-outline-primary" />

                                        </div>
                                    </div>
                                </div>

                            </div>
                        </div>

                    </div>
                </div>
            </div>

            <!-- THANH TOÁN -->
            <div class="col-lg-6 mt-4">
                <div class="card border-top border-5 border-warning shadow-sm">

                    <div class="card-body">

                        <div class="d-flex mb-3">

                            <img src="https://cdn.galaxycine.vn/media/2025/5/9/yadang-500_1746783491666.jpg"
                                class="img-fluid rounded me-3"
                                style="width: 150px; height: 270px; object-fit: cover;" />

                            <div>
                                <h5 class="fw-bold">Yadang: Ba Mặt Lật Kèo
                                </h5>

                                <p class="text-muted small">
                                    Tiếng Hàn - Phụ đề Tiếng Việt
                                </p>
                            </div>

                        </div>

                        <p>
                            Suất chiếu:
                        <strong>19:00</strong> -
                        <strong>Thứ Ba, ngày 1/7/2025</strong>
                        </p>

                        <hr style="border: 1px dashed;" />

                        <!-- Voucher -->
                        <div class="d-flex mt-3">

                            <asp:TextBox ID="txtVoucher"
                                runat="server"
                                CssClass="form-control me-3"
                                placeholder="Nhập mã voucher">
                            </asp:TextBox>

                            <asp:Button ID="btnVoucher"
                                runat="server"
                                Text="Áp Dụng"
                                CssClass="btn btn-info text-light" />

                        </div>

                        <hr style="border: 1px dashed;" />

                        <!-- Tổng -->
                        <div class="d-flex justify-content-between">
                            <strong>Tổng cộng</strong>
                            <strong class="text-danger">0₫
                            </strong>
                        </div>
                    </div>

                    <div class="card-footer">
                        <div class="row">
                            <div class="col-lg-6"></div>

                            <div class="col-lg-6">
                                <asp:Button ID="btnThanhToan"
                                    runat="server"
                                    Text="Thanh Toán"
                                    CssClass="btn btn-warning w-100"
                                    Enabled="false" />
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
</asp:Content>
