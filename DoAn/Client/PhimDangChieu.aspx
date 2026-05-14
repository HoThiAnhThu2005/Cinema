<%@ Page Language="C#" MasterPageFile="~/Client/Site.Master" AutoEventWireup="true" CodeBehind="PhimDangChieu.aspx.cs" Inherits="DoAn.Client.PhimDangChieu" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <style>
        body { background: #f5f5f5; }
        .movie-item { transition: transform 0.3s, box-shadow 0.3s; overflow: hidden; height: 100%; }
        .movie-item:hover { transform: translateY(-8px); box-shadow: 0 8px 16px rgba(0,0,0,0.2); }
        .movie-item:hover .btn-overlay { opacity: 1; }
        .btn-overlay { top: 50%; left: 50%; transform: translate(-50%, -50%); opacity: 0; transition: opacity 0.3s; z-index: 10;}
        .card-img-top::after { content: ''; position: absolute; top: 0; left: 0; width: 100%; height: 100%; background: rgba(0,0,0,0.5); opacity: 0; transition: 0.3s; }
        .movie-item:hover .card-img-top::after { opacity: 1; }
    </style>

    <div class="container mt-4 mb-5">
        <div class="text-center mb-4">
            <h3 class="text-uppercase fw-bold text-dark border-bottom border-danger d-inline-block pb-2">PHIM ĐANG CHIẾU</h3>
        </div>

        <div class="row g-4">
            <asp:Repeater ID="Repeater1" runat="server">
                <ItemTemplate>
                    <div class="col-lg-3 col-md-4 col-sm-6">
                        <div class="movie-item card rounded position-relative h-100 border-0 shadow-sm">
                            
                            <!-- HÌNH ẢNH CỦA PHIM -->
                            <div class="card-img-top position-relative overflow-hidden" style="height: 400px;">
                                <<img src='<%# ResolveUrl(Eval("HinhAnh").ToString()) %>' alt="Poster" class="img-fluid w-100 h-100" style="object-fit: cover;" />
                            </div>

                            <!-- NÚT MUA VÉ VÀ TRAILER -->
                            <div class="btn-overlay text-center position-absolute w-100">
                                <a href='ChiTietPhim.aspx?MaPhim=<%# Eval("MaPhim") %>'>
                                    <button type="button" class="btn btn-warning fw-bold mb-2 shadow" style="width: 140px;">
                                        <i class="fa-solid fa-ticket"></i> Mua vé
                                    </button>
                                </a><br />
                                <a href='<%# Eval("Trailer") %>' target="_blank">
                                    <button type="button" class="btn btn-outline-light fw-bold shadow" style="width: 140px;">
                                        <i class="fa-solid fa-circle-play"></i> Trailer
                                    </button>
                                </a>
                            </div>

                            <!-- TÊN PHIM VÀ THỂ LOẠI -->
                            <div class="card-body text-center bg-white">
                                <h6 class="text-truncate fw-bold mb-1" title='<%# Eval("TenPhim") %>'><%# Eval("TenPhim") %></h6>
                                <small class="text-muted"><%# Eval("TheLoai") %></small>
                            </div>
                            
                        </div>
                    </div>
                </ItemTemplate>
            </asp:Repeater>
        </div>
    </div>
</asp:Content>