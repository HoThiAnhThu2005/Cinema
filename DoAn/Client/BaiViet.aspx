<%@ Page Language="C#" MasterPageFile="~/Client/Site.Master" AutoEventWireup="true" CodeBehind="BaiViet.aspx.cs" Inherits="DoAn.Client.BaiViet" %>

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

        .movie-item {
            transition: transform 0.3s, box-shadow 0.3s;
            overflow: hidden;
            height: 100%;
        }

            .movie-item:hover {
                transform: translateY(-8px);
                box-shadow: 0 8px 16px rgba(0,0,0,0.2);
            }

                .movie-item:hover .btn-overlay {
                    opacity: 1;
                }

        .btn-overlay {
            top: 50%;
            left: 50%;
            transform: translate(-50%, -50%);
            opacity: 0;
            transition: opacity 0.3s;
        }
    </style>
    <div class="container-fluid p-0 mt-4">
        <div class="row g-0">
            <div class="col-lg-6 pe-2">
                <div class="card">
                    <div class="row mt-4 mx-2">
                        <div class="col-lg-12">
                            <div class="card mb-3">
                                <asp:Image ID="Image1" runat="server"
                                    ImageUrl="https://cdn2.tuoitre.vn/zoom/700_390/2018/6/11/photo1528694960482-1528694960482702383188.jpg"
                                    CssClass="card-img-top" />
                                <div class="card-body">
                                    <h5 class="card-title">Thế giới khủng long và câu hỏi về sự ngạo mạn của loài người </h5>
                                    <p class="card-text">
                                        TTO - Đạo diễn Steven Spielberg đã quyết định xoá xổ công viên khủng long trong tập phim thứ 5 Thế giới khủng long: vương quốc sụp đổ để mang những sinh vật khổng lồ này đi vào xã hội loài người.
                                    </p>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>

                <h5 class="mt-3">Các Bài Viết Khác</h5>
                <hr />
                <div class="row g-2">
                    <asp:Repeater ID="Repeater1" runat="server">
                        <ItemTemplate>
                            <div class="col-lg-6 d-flex">
                                <div class="card w-100">
                                    <img src='<%# Eval("HinhAnh") %>'
                                        class="card-img-top"
                                        alt="" />

                                    <div class="card-body">
                                        <h6 class="card-title">
                                            <%# Eval("TieuDe") %> </h6>

                                        <p class="card-text">
                                            <small>
                                                <%# Eval("MoTa") %>
                                            </small>
                                        </p>
                                    </div>
                                </div>
                            </div>
                        </ItemTemplate>
                    </asp:Repeater>
                </div>
            </div>

            <div class="col-lg-6 ps-2">
                <div class="card p-3">
                    <asp:Repeater ID="Repeater2" runat="server">
                        <ItemTemplate>
                            <div class="col-lg-12 d-flex justify-content-between mb-3">
                                <div class="card w-100">
                                    <div class="row g-0">
                                        <div class="col-lg-5">
                                            <img src='<%# Eval("HinhAnh") %>'
                                                class="img-fluid w-100"
                                                style="height: 150px; object-fit: cover;" />
                                        </div>

                                        <div class="col-lg-7">
                                            <div class="card-body">
                                                <h5 class="text-truncate">
                                                    <%# Eval("TieuDe") %>
                                                </h5>
                                                <p class="mb-0">
                                                    <%# Eval("MoTa") %>
                                                </p>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                            </div>
                            <hr />
                        </ItemTemplate>
                    </asp:Repeater>
                </div>
            </div>
        </div>
    </div>

</asp:Content>
