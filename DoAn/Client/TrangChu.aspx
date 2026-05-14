<%@ Page Language="C#" MasterPageFile="~/Client/Site.Master" AutoEventWireup="true" CodeBehind="TrangChu.aspx.cs" Inherits="DoAn.Client.TrangChu" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

    <style>
        body {
            background: #f5f5f5;
        }

        .movie-card img {
            height: 400px;
            object-fit: cover;
        }

        .movie-card {
            transition: 0.3s;
        }

            .movie-card:hover {
                transform: translateY(-5px);
            }

        .carousel-item img {
            height: 600px;
            object-fit: cover;
        }
    </style>

    <!-- CAROUSEL -->
    <div id="demo" class="carousel slide" data-bs-ride="carousel">
        <div class="carousel-indicators">
            <button type="button" data-bs-target="#demo" data-bs-slide-to="0" class="active"></button>
            <button type="button" data-bs-target="#demo" data-bs-slide-to="1"></button>
            <button type="button" data-bs-target="#demo" data-bs-slide-to="2"></button>
        </div>

        <div class="carousel-inner">

            <div class="carousel-item active">
                <asp:Image ID="Image1" runat="server"
                    ImageUrl="~/Image/Carousel/ca1.jpg"
                    CssClass="d-block w-100" />
            </div>

            <div class="carousel-item">
                <asp:Image ID="Image2" runat="server"
                    ImageUrl="~/Image/Carousel/ca2.jpg"
                    CssClass="d-block w-100" />
            </div>

            <div class="carousel-item">
                <asp:Image ID="Image3" runat="server"
                    ImageUrl="~/Image/Carousel/ca3.jpg"
                    CssClass="d-block w-100" />
            </div>

        </div>

        <button class="carousel-control-prev"
            type="button"
            data-bs-target="#demo"
            data-bs-slide="prev">

            <span class="carousel-control-prev-icon"></span>

        </button>

        <button class="carousel-control-next"
            type="button"
            data-bs-target="#demo"
            data-bs-slide="next">

            <span class="carousel-control-next-icon"></span>

        </button>

    </div>

    <!-- DỊCH VỤ -->
    <div class="container my-5">
        <div class="card p-4 shadow">
            <h3 class="text-center mb-4">DỊCH VỤ TẠI DZCINEMA </h3>

            <div class="row text-center">
                <div class="col-md-3">
                    <i class="fa fa-ticket fa-3x text-danger mb-3"></i>
                    <h5>Đặt vé nhanh chóng</h5>
                    <p class="text-muted">Chọn ghế trực tuyến dễ dàng </p>
                </div>

                <div class="col-md-3">
                    <i class="fa fa-film fa-3x text-success mb-3"></i>
                    <h5>Kho phim đa dạng</h5>
                    <p class="text-muted">Phim bom tấn hấp dẫn  </p>
                </div>

                <div class="col-md-3">
                    <i class="fa fa-clock fa-3x text-warning mb-3"></i>
                    <h5>Lịch chiếu linh hoạt</h5>
                    <p class="text-muted">
                        Suất chiếu cả ngày
               
                    </p>
                </div>

                <div class="col-md-3">
                    <i class="fa fa-shopping-cart fa-3x text-primary mb-3"></i>
                    <h5>Combo ưu đãi</h5>
                    <p class="text-muted">
                        Nhiều combo siêu hấp dẫn
               
                    </p>
                </div>

            </div>

        </div>

    </div>

    <!-- PHIM ĐANG CHIẾU -->
    <div class="container">

        <h2 class="text-center fw-bold mb-4">PHIM ĐANG CHIẾU
        </h2>

        <div class="row">

            <asp:Repeater ID="Repeater1" runat="server">

                <ItemTemplate>

                    <div class="col-lg-3 col-md-6 mb-4">

                        <div class="card movie-card shadow-sm h-100">

                            <img src='<%# ResolveUrl(Eval("HinhAnh").ToString()) %>' alt="Poster" ... />

                            <div class="card-body d-flex flex-column">

                                <h5 class="text-warning fw-bold">
                                    <%# Eval("TenPhim") %>
                                </h5>

                                <p class="text-muted">
                                    <%# Eval("TheLoai") %>
                                </p>

                                <div class="mt-auto">

                                    <a href='ChiTietPhim.aspx?MaPhim=<%# Eval("MaPhim") %>'
                                        class="btn btn-outline-danger w-100">Đặt Vé

                                    </a>

                                </div>

                            </div>

                        </div>

                    </div>

                </ItemTemplate>

            </asp:Repeater>

        </div>

        <div class="text-center">

            <asp:Button ID="Button1"
                runat="server"
                Text="Xem tất cả phim đang chiếu"
                CssClass="btn btn-outline-danger rounded-pill" />

        </div>

    </div>

    <!-- VỀ CHÚNG TÔI -->
    <div class="container my-5">
        <div class="card p-5 border-0 shadow-sm rounded-4" style="background-color: #000957;">
            <h3 class="text-center text-uppercase fw-bold mb-5 text-light">Về chúng tôi </h3>
            <div class="row align-items-center">
                <!-- LEFT -->
                <div class="col-md-7">
                    <h4 class="fw-bold mb-3"><span class="text-danger">Mua vé xem phim </span><span class="text-primary">Online </span><span class="text-light">trên DZCinema </span></h4>
                    <p class="text-light fs-5 mb-4">Trải nghiệm mua vé trực tuyến dễ dàng, nhiều ưu đãi hấp dẫn và kết nối với các cụm rạp lớn trên toàn quốc. </p>
                    <ul class="list-unstyled fs-5">
                        <li class="mb-3 d-flex align-items-start"><i class="fa fa-check-circle text-success me-2 mt-1"></i><span class="text-light">Mua vé Online, trải nghiệm phim hay </span></li>
                        <li class="mb-3 d-flex align-items-start"><i class="fa fa-check-circle text-success me-2 mt-1"></i><span class="text-light">Đặt vé an toàn, tiện lợi trong vài bước </span></li>
                        <li class="mb-3 d-flex align-items-start"><i class="fa fa-check-circle text-success me-2 mt-1"></i><span class="text-light">Tự do chọn chỗ ngồi, combo bắp nước siêu hot </span></li>
                        <li class="mb-3 d-flex align-items-start"><i class="fa fa-check-circle text-success me-2 mt-1"></i><span class="text-light">Lưu lịch sử đặt vé, quản lý vé dễ dàng </span></li>
                    </ul>
                </div>
                <!-- RIGHT -->
                <div class="col-md-5 text-center">
                    <asp:Image ID="imgAbout" runat="server" ImageUrl="https://media.baamboozle.com/uploads/images/55836/1682378705_349492_import-url.png" CssClass="img-fluid rounded-3 shadow-sm" />
                </div>
            </div>
        </div>
    </div>

    <!-- PHIM SẮP CHIẾU -->
    <div class="container mt-5">

        <h2 class="text-center fw-bold mb-4">PHIM SẮP CHIẾU
        </h2>

        <div class="row">

            <asp:Repeater ID="Repeater2" runat="server">

                <ItemTemplate>

                    <div class="col-md-3 mb-4 d-flex">

                        <div class="card w-100 shadow-sm"
                            style="background-color: rgb(255,242,242);">

                            <img src='<%# ResolveUrl(Eval("HinhAnh").ToString()) %>' alt="Poster" ... />
                                class="card-img-top"
                                style="height: 350px; object-fit: cover;" />

                            <div class="card-body">

                                <span class="badge bg-info mb-2">
                                    <%# Eval("NgayPhatHanh") %>
                                </span>

                                <h5 class="card-title text-warning fw-bold">
                                    <%# Eval("TenPhim") %>
                                </h5>

                                <p class="card-text">
                                    <%# Eval("TheLoai") %>
                                </p>

                                <asp:Button ID="Button2"
                                    runat="server"
                                    Text="Nhắc tôi"
                                    CssClass="btn btn-outline-info btn-sm mt-2" />

                            </div>

                        </div>

                    </div>

                </ItemTemplate>

            </asp:Repeater>

        </div>

        <div class="text-center">
            <asp:Button ID="Button3"
                runat="server"
                Text="Xem tất cả phim sắp chiếu"
                CssClass="btn btn-outline-info rounded-pill" />
        </div>

    </div>
</asp:Content>
