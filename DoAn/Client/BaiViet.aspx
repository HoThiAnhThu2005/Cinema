<%@ Page Language="C#" MasterPageFile="~/Client/Site.Master" AutoEventWireup="true" CodeBehind="BaiViet.aspx.cs" Inherits="DoAn.Client.BaiViet" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <div class="container py-4">
        <div class="row">
            <!-- CỘT TRÁI: DANH SÁCH BÀI VIẾT CHÍNH -->
            <div class="col-lg-8 mb-4">
                <h4 class="fw-bold mb-3 border-bottom pb-2">TIN TỨC - KHUYẾN MÃI</h4>
                
                <div class="row g-4">
                    <asp:Repeater ID="Repeater1" runat="server">
                        <ItemTemplate>
                            <div class="col-md-6">
                                <div class="card h-100 border-0 shadow-sm">
                                    <img src='<%# Eval("HinhAnh") %>' class="card-img-top" style="height: 200px; object-fit: cover;" alt="Hình bài viết" />
                                    <div class="card-body">
                                        <small class="text-muted"><i class="fa-regular fa-clock"></i> <%# Eval("NgayDang", "{0:dd/MM/yyyy}") %></small>
                                        <h5 class="card-title fw-bold mt-2 text-primary text-truncate" title='<%# Eval("TieuDe") %>'>
                                            <%# Eval("TieuDe") %>
                                        </h5>
                                        <p class="card-text text-muted" style="display: -webkit-box; -webkit-line-clamp: 3; -webkit-box-orient: vertical; overflow: hidden;">
                                            <%# Eval("MoTa") %>
                                        </p>
                                    </div>
                                    <div class="card-footer bg-white border-0">
                                        <button class="btn btn-outline-danger btn-sm">Xem chi tiết <i class="fa-solid fa-angle-right"></i></button>
                                    </div>
                                </div>
                            </div>
                        </ItemTemplate>
                    </asp:Repeater>
                </div>
            </div>

            <!-- CỘT PHẢI: BÀI VIẾT MỚI NHẤT -->
            <div class="col-lg-4">
                <div class="card border-0 shadow-sm p-3 sticky-top" style="top: 20px;">
                    <h5 class="fw-bold mb-3 border-bottom pb-2 text-danger">TIN MỚI NHẤT</h5>
                    
                    <asp:Repeater ID="Repeater2" runat="server">
                        <ItemTemplate>
                            <div class="d-flex mb-3 align-items-center">
                                <img src='<%# Eval("HinhAnh") %>' class="rounded me-3" style="width: 80px; height: 60px; object-fit: cover;" />
                                <div>
                                    <h6 class="mb-1 text-dark fw-bold text-truncate" style="max-width: 200px;" title='<%# Eval("TieuDe") %>'>
                                        <%# Eval("TieuDe") %>
                                    </h6>
                                    <small class="text-muted"><%# Eval("NgayDang", "{0:dd/MM/yyyy}") %></small>
                                </div>
                            </div>
                        </ItemTemplate>
                    </asp:Repeater>
                    
                </div>
            </div>
        </div>
    </div>
</asp:Content>