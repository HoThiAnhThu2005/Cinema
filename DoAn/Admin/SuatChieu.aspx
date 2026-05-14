<%@ Page Language="C#" MasterPageFile="~/Admin/Admin.Master" AutoEventWireup="true" CodeBehind="SuatChieu.aspx.cs" Inherits="DoAn.Admin.SuatChieu" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <div class="container">
        <asp:HiddenField ID="hdMaSuatChieu" runat="server" />
        <div class="row">
            <div class="col-lg-12">
                <div class="card radius-10 border-top border-0 border-3 border-info">
                    <div class="card-header d-flex justify-content-between">
                        <h4 class="mt-2"><b>DANH SÁCH SUẤT CHIẾU</b></h4>
                        <asp:LinkButton ID="btnMoModalThem" runat="server" CssClass="btn btn-primary" OnClick="btnMoModalThem_Click">
                            <i class="fa-solid fa-plus"></i> Thêm suất chiếu mới
                        </asp:LinkButton>
                    </div>

                    <div class="card-body table-responsive">
                        <table class="table table-bordered table-hover align-middle">
                            <thead>
                                <tr class="bg-primary text-light text-nowrap text-center">
                                    <th>#</th>
                                    <th>Tên Phim</th>
                                    <th>Phòng</th>
                                    <th>Ngày Chiếu</th>
                                    <th>Bắt Đầu</th>
                                    <th>Kết Thúc</th>
                                    <th>Trạng Thái</th>
                                    <th>Thao tác</th>
                                </tr>
                            </thead>
                            <tbody>
                                <asp:Repeater ID="rptSuatChieu" runat="server">
                                    <ItemTemplate>
                                        <tr class="text-center">
                                            <td><%# Container.ItemIndex + 1 %></td>
                                            <td class="text-start"><%# Eval("TenPhim") %></td>
                                            <td><%# Eval("TenPhong") %></td>
                                            <td><%# Eval("NgayChieu", "{0:dd/MM/yyyy}") %></td>
                                            <td><%# Eval("GioBatDau") %></td>
                                            <td><%# Eval("GioKetThuc") %></td>
                                            <td>
                                                <span class='badge <%# Eval("TrangThai").ToString() == "1" ? "bg-success" : "bg-secondary" %>'>
                                                    <%# Eval("TrangThai").ToString() == "1" ? "Hiển thị" : "Tạm ẩn" %>
                                                </span>
                                            </td>
                                            <td class="text-nowrap">
                                                <asp:LinkButton ID="btnEdit" runat="server" CssClass="btn btn-sm btn-info text-light" 
                                                    CommandArgument='<%# Eval("MaSuatChieu") %>' OnClick="btnEdit_Click">Sửa</asp:LinkButton>
                                                <asp:LinkButton ID="btnDelete" runat="server" CssClass="btn btn-sm btn-danger ms-1" 
                                                    OnClientClick="return confirm('Xóa suất chiếu này?');"
                                                    CommandArgument='<%# Eval("MaSuatChieu") %>' OnClick="btnDelete_Click">Xóa</asp:LinkButton>
                                            </td>
                                        </tr>
                                    </ItemTemplate>
                                </asp:Repeater>
                            </tbody>
                        </table>
                    </div>
                </div>
            </div>
        </div>

        <!-- MODAL THÊM / SỬA -->
        <div class="modal fade" id="suatChieuModal" tabindex="-1" aria-hidden="true">
            <div class="modal-dialog modal-lg">
                <div class="modal-content">
                    <div class="modal-header bg-primary text-white">
                        <h5 class="modal-title"><asp:Literal ID="ltrModalTitle" runat="server" Text="THÊM SUẤT CHIẾU"></asp:Literal></h5>
                        <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal"></button>
                    </div>
                    <div class="modal-body">
                        <div class="row">
                            <div class="col-md-6 mb-3">
                                <label class="form-label fw-bold">Chọn Phim</label>
                                <asp:DropDownList ID="ddlPhim" runat="server" CssClass="form-select"></asp:DropDownList>
                            </div>
                            <div class="col-md-6 mb-3">
                                <label class="form-label fw-bold">Chọn Phòng</label>
                                <asp:DropDownList ID="ddlPhong" runat="server" CssClass="form-select"></asp:DropDownList>
                            </div>
                            <div class="col-md-4 mb-3">
                                <label class="form-label fw-bold">Ngày Chiếu</label>
                                <asp:TextBox ID="txtNgayChieu" runat="server" TextMode="Date" CssClass="form-control"></asp:TextBox>
                            </div>
                            <div class="col-md-4 mb-3">
                                <label class="form-label fw-bold">Giờ Bắt Đầu</label>
                                <asp:TextBox ID="txtGioBD" runat="server" TextMode="Time" CssClass="form-control"></asp:TextBox>
                            </div>
                            <div class="col-md-4 mb-3">
                                <label class="form-label fw-bold">Giờ Kết Thúc</label>
                                <asp:TextBox ID="txtGioKT" runat="server" TextMode="Time" CssClass="form-control"></asp:TextBox>
                            </div>
                            <div class="col-md-6 mb-3">
                                <label class="form-label fw-bold">Trạng Thái</label>
                                <asp:DropDownList ID="ddlTrangThai" runat="server" CssClass="form-select">
                                    <asp:ListItem Text="Hiển thị" Value="1"></asp:ListItem>
                                    <asp:ListItem Text="Tạm ẩn" Value="0"></asp:ListItem>
                                </asp:DropDownList>
                            </div>
                        </div>
                    </div>
                    <div class="modal-footer">
                        <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Hủy</button>
                        <asp:Button ID="btnLuu" runat="server" Text="Lưu suất chiếu" CssClass="btn btn-primary" OnClick="btnLuu_Click" />
                    </div>
                </div>
            </div>
        </div>
    </div>

    <script>
        function openModal() {
            var myModal = new bootstrap.Modal(document.getElementById('suatChieuModal'));
            myModal.show();
        }
    </script>
</asp:Content>