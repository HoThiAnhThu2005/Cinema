<%@ Page Title="Chi Tiết Phim" Language="C#" MasterPageFile="~/Client/Site.Master" AutoEventWireup="true" CodeBehind="ChiTietPhim.aspx.cs" Inherits="DoAn.Client.ChiTietPhim" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <div class="container py-5">
        <div class="row">
            <!-- CỘT TRÁI: POSTER & TRAILER -->
            <div class="col-lg-4 col-md-5 mb-4 text-center">
                <asp:Image ID="imgPoster" runat="server" CssClass="img-fluid rounded-4 shadow-lg" style="width: 100%; max-height: 550px; object-fit: cover;" />
                <div class="mt-4 d-grid gap-2">
                    <asp:HyperLink ID="hlTrailer" runat="server" CssClass="btn btn-outline-danger btn-lg fw-bold rounded-pill" Target="_blank">
                        <i class="fa-brands fa-youtube"></i> Xem Trailer
                    </asp:HyperLink>
                </div>
            </div>

            <!-- CỘT PHẢI: THÔNG TIN PHIM -->
            <div class="col-lg-8 col-md-7 ps-lg-5">
                <h1 class="text-uppercase fw-bold text-dark mb-3" style="font-size: 2.5rem;">
                    <asp:Literal ID="ltrTenPhim" runat="server"></asp:Literal>
                </h1>
                
                <ul class="list-unstyled lh-lg fs-5 text-muted mb-4">
                    <li><i class="fa-solid fa-tags text-warning me-2"></i> <strong>Thể loại:</strong> <asp:Literal ID="ltrTheLoai" runat="server"></asp:Literal></li>
                    <li><i class="fa-solid fa-clock text-warning me-2"></i> <strong>Thời lượng:</strong> <asp:Literal ID="ltrThoiLuong" runat="server"></asp:Literal> phút</li>
                    <li><i class="fa-solid fa-calendar-days text-warning me-2"></i> <strong>Khởi chiếu:</strong> <asp:Literal ID="ltrNgayPhatHanh" runat="server"></asp:Literal></li>
                    <li><i class="fa-solid fa-globe text-warning me-2"></i> <strong>Quốc gia:</strong> <asp:Literal ID="ltrQuocGia" runat="server"></asp:Literal></li>
                    <li><i class="fa-solid fa-user-tie text-warning me-2"></i> <strong>Đạo diễn:</strong> <asp:Literal ID="ltrDaoDien" runat="server"></asp:Literal></li>
                </ul>

                <h5 class="fw-bold border-bottom border-2 border-danger d-inline-block pb-2 mb-3">NỘI DUNG PHIM</h5>
                <p class="text-justify lh-base text-secondary" style="font-size: 16px;">
                    <asp:Literal ID="ltrMoTa" runat="server"></asp:Literal>
                </p>

                <!-- KHU VỰC CHỌN SUẤT CHIẾU -->
                <div class="mt-5 bg-light p-4 rounded-4 shadow-sm border">
                    <h4 class="fw-bold text-danger mb-4"><i class="fa-solid fa-ticket"></i> LỊCH CHIẾU & ĐẶT VÉ</h4>
                    
                    <asp:Label ID="lblKhongCoSuatChieu" runat="server" CssClass="text-danger fst-italic fw-bold" Visible="false" Text="Hiện tại phim này chưa có suất chiếu nào. Vui lòng quay lại sau!"></asp:Label>
                    
                    <div class="d-flex flex-wrap gap-3">
                        <asp:Repeater ID="rptSuatChieu" runat="server">
                            <ItemTemplate>
                                <!-- NÚT CHỌN SUẤT CHIẾU (Đã tích hợp Link thẳng đến trang Đặt Vé) -->
                                <a href='DatVe.aspx?MaSuatChieu=<%# Eval("MaSuatChieu") %>' class="btn btn-outline-primary text-center px-4 py-2 shadow-sm" style="border-radius: 12px; transition: 0.3s;">
                                    <h5 class="fw-bold mb-1"><%# Eval("GioBatDau") %></h5>
                                    <small class="text-secondary"><%# Eval("NgayChieu", "{0:dd/MM/yyyy}") %><br /><%# Eval("TenPhong") %></small>
                                </a>
                            </ItemTemplate>
                        </asp:Repeater>
                    </div>
                </div>

            </div>
        </div>
    </div>
</asp:Content>