<%@ Page Language="C#" MasterPageFile="~/Client/Site.Master" AutoEventWireup="true" CodeBehind="PhimDangChieu.aspx.cs" Inherits="DoAn.Client.PhimDangChieu" %>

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
    <!-- PHIM ĐANG CHIẾU -->
    <div class="container mt-3">
        <div class="row">
            <div class="text-center mb-3">
                <h4 class="text-uppercase fs-3 text-dark">Phim Đang Chiếu
                </h4>
            </div>
            <asp:Repeater ID="Repeater1" runat="server">
                <ItemTemplate>
                    <div class="col-lg-3 col-md-4 rounded mb-3">
                        <div class="movie-item rounded position-relative">
                            <!-- IMAGE -->
                            <div class="card-img-top">
                                <img src='<%# Eval("HinhAnh") %>'
                                    class="img-fluid w-100"
                                    alt=""
                                    style="height: 500px; object-fit: cover;" />
                            </div>

                            <!-- OVERLAY BUTTON -->
                            <div class="btn-overlay text-center position-absolute w-100">
                                <a href='ChiTietPhim.aspx?MaPhim=<%# Eval("MaPhim") %>'>
                                    <button type="button" class="btn btn-warning p-2" style="width: 170px;">
                                        <i class="fa-solid fa-ticket"></i>
                                        Mua vé
                       
                                    </button>
                                </a>
                                <br />
                                <a href='<%# Eval("Trailer") %>' target="_blank">
                                    <button type="button" class="btn btn-outline-light p-2 mt-2" style="width: 170px;">
                                        <i class="fa-solid fa-circle-play"></i>
                                        Trailer
                       
                                    </button>
                                </a>
                            </div>

                            <!-- TITLE -->
                            <span class="d-block text-truncate fs-6 fw-bold px-2 pt-2 pb-2">
                                <%# Eval("TenPhim") %>
                            </span>
                        </div>
                    </div>
                </ItemTemplate>
            </asp:Repeater>
        </div>
    </div>
</asp:Content>

