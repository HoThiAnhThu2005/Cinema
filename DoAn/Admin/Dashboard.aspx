<%@ Page Language="C#" MasterPageFile="~/Admin/Admin.Master" AutoEventWireup="true" CodeBehind="Dashboard.aspx.cs" Inherits="DoAn.Admin.Dashboard" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <div class="page-content">
        <div class="row row-cols-1 row-cols-md-2 row-cols-xl-4">
            <div class="col">
                <div class="card radius-10 border-start border-0 border-3 border-info">
                    <div class="card-body">
                        <div class="d-flex align-items-center">
                            <div class="text-wrap">
                                <p class="mb-0 text-secondary">Tổng doanh thu</p>
                                <h4 class="my-1 text-info">
                                    <asp:Label ID="lblTongDoanhThu" runat="server" Text="0 VNĐ"></asp:Label>
                                </h4>
                            </div>
                            <div class="widgets-icons-2 rounded-circle bg-info text-white ms-auto p-3">
                                <i class="bx bxs-wallet"></i>
                            </div>
                        </div>
                    </div>
                </div>
            </div>

            <div class="col">
                <div class="card radius-10 border-start border-0 border-3 border-danger">
                    <div class="card-body">
                        <div class="d-flex align-items-center">
                            <div class="text-wrap">
                                <p class="mb-0 text-secondary">Tổng Phim</p>
                                <h4 class="my-1 text-danger">
                                    <asp:Label ID="lblTongPhim" runat="server" Text="0"></asp:Label>
                                </h4>
                            </div>
                            <div class="widgets-icons-2 rounded-circle bg-danger text-white ms-auto p-3">
                                <i class="bx bx-film"></i>
                            </div>
                        </div>
                    </div>
                </div>
            </div>

            <div class="col">
                <div class="card radius-10 border-start border-0 border-3 border-warning">
                    <div class="card-body">
                        <div class="d-flex align-items-center">
                            <div>
                                <p class="mb-0 text-secondary">Tổng Vé Đã Bán</p>
                                <h4 class="my-1 text-warning">
                                    <asp:Label ID="lblTongVe" runat="server" Text="0"></asp:Label>
                                </h4>
                            </div>
                            <div class="widgets-icons-2 rounded-circle bg-warning text-white ms-auto p-3">
                                <i class="bx bxs-group"></i>
                            </div>
                        </div>
                    </div>
                </div>
            </div>

            <div class="col">
                <div class="card radius-10 border-start border-0 border-3 border-success">
                    <div class="card-body">
                        <div class="d-flex align-items-center">
                            <div>
                                <p class="mb-0 text-secondary">Tổng Phòng Chiếu</p>
                                <h4 class="my-1 text-success">
                                    <asp:Label ID="lblTongPhong" runat="server" Text="0"></asp:Label>
                                </h4>
                            </div>
                            <div class="widgets-icons-2 rounded-circle bg-success text-white ms-auto p-3">
                                <i class="bx bx-building"></i>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>

        <div class="row mt-4">
            <div class="col-lg-8 d-flex">
                <div class="card radius-10 border-top border-0 border-3 border-info flex-fill">
                    <div class="card-body text-center mt-5 text-muted">
                        <i class="fa-solid fa-chart-line fa-3x mb-3"></i>
                        <h5>Biểu đồ doanh thu sẽ được cập nhật trong tương lai</h5>
                    </div>
                </div>
            </div>

            <div class="col-lg-4 d-flex">
                <div class="card radius-10 border-top border-0 border-3 border-success flex-fill">
                    <div class="card-body">
                        <h4 class="mt-2"><b>TÍNH NĂNG NHANH</b></h4>
                        <hr />
                        <a href='<%= ResolveUrl("~/Admin/Phim.aspx") %>' class="btn btn-outline-primary w-100 mb-2">Quản lý Phim</a>
                        <a href='<%= ResolveUrl("~/Admin/SuatChieu.aspx") %>' class="btn btn-outline-success w-100 mb-2">Quản lý Suất Chiếu</a>
                        <a href='<%= ResolveUrl("~/Admin/Ve.aspx") %>' class="btn btn-outline-warning w-100">Quản lý Vé</a>
                    </div>
                </div>
            </div>
        </div>
    </div>
</asp:Content>