<%@ Page Language="C#" MasterPageFile="~/Admin/Admin.Master" AutoEventWireup="true" CodeBehind="Ve.aspx.cs" Inherits="DoAn.Admin.Ve" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <div class="container-fluid">
        <!-- Lưu mã vé đang thao tác -->
        <asp:HiddenField ID="hdMaVe" runat="server" />

        <div class="card radius-10 border-top border-0 border-3 border-primary shadow-sm mt-3">
            <div class="card-header d-flex justify-content-between align-items-center">
                <h4 class="card-title my-1"><b>DANH SÁCH VÉ</b></h4>
            </div>

            <div class="card-body">
                <div class="table-responsive">
                    <table class="table table-bordered table-hover align-middle">
                        <thead class="table-primary text-center">
                            <tr class="text-nowrap">
                                <th>#</th>
                                <th>Mã Vé</th>
                                <th>Khách Hàng</th>
                                <th>Tên Phim</th>
                                <th>Suất Chiếu</th>
                                <th>Tổng Tiền</th>
                                <th>Ngày Đặt</th>
                                <th>Trạng Thái</th>
                                <th>Thao tác</th>
                            </tr>
                        </thead>

                        <tbody>
                            <asp:Repeater ID="rptVe" runat="server">
                                <ItemTemplate>
                                    <tr class="text-center text-nowrap">
                                        <td><%# Container.ItemIndex + 1 %></td>
                                        <td class="fw-bold text-danger">DZ<%# Eval("MaVe") %></td>
                                        <td class="text-start"><%# Eval("HoTen") %></td>
                                        <td class="text-start text-wrap" style="max-width: 200px;"><%# Eval("TenPhim") %></td>
                                        <td><%# Eval("GioBatDau") %> - <%# Eval("NgayChieu", "{0:dd/MM/yyyy}") %></td>
                                        <td class="fw-bold text-success"><%# Eval("TongTien", "{0:0,0}") %> ₫</td>
                                        <td><%# Eval("NgayDat", "{0:dd/MM/yyyy HH:mm}") %></td>
                                        <td>
                                            <span class='badge <%# 
                                                Eval("TrangThai").ToString() == "1" ? "bg-success" : 
                                                (Eval("TrangThai").ToString() == "0" ? "bg-warning text-dark" : "bg-danger") 
                                            %>'>
                                                <%# Eval("TrangThai").ToString() == "1" ? "Đã thanh toán" : 
                                                   (Eval("TrangThai").ToString() == "0" ? "Chưa thanh toán" : "Đã hủy") %>
                                            </span>
                                        </td>
                                        <td>
                                            <asp:LinkButton ID="btnEdit" runat="server" CssClass="btn btn-sm btn-info text-light" 
                                                CommandArgument='<%# Eval("MaVe") %>' OnClick="btnEdit_Click">
                                                <i class="fa-solid fa-eye"></i> Xem/Sửa
                                            </asp:LinkButton>

                                            <asp:LinkButton ID="btnDelete" runat="server" CssClass="btn btn-sm btn-danger ms-1" 
                                                OnClientClick="return confirm('Bạn có chắc chắn muốn xóa vé này? Thao tác này không thể hoàn tác!');"
                                                CommandArgument='<%# Eval("MaVe") %>' OnClick="btnDelete_Click">
                                                <i class="fa-solid fa-trash"></i> Xóa
                                            </asp:LinkButton>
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

    <!-- MODAL CHI TIẾT & CẬP NHẬT VÉ -->
    <div class="modal fade" id="capNhatModal" tabindex="-1" aria-hidden="true">
        <div class="modal-dialog modal-lg">
            <div class="modal-content">
                <div class="modal-header bg-primary text-white">
                    <h5 class="modal-title">CHI TIẾT VÉ: <asp:Literal ID="ltrMaVeModal" runat="server"></asp:Literal></h5>
                    <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal"></button>
                </div>

                <div class="modal-body">
                    <div class="row">
                        <!-- KHÁCH HÀNG -->
                        <div class="col-lg-6 mb-3">
                            <label class="form-label fw-bold">Khách Hàng</label>
                            <asp:TextBox ID="txtKhachHang" runat="server" CssClass="form-control bg-light" ReadOnly="true"></asp:TextBox>
                        </div>

                        <!-- SUẤT CHIẾU -->
                        <div class="col-lg-6 mb-3">
                            <label class="form-label fw-bold">Suất Chiếu</label>
                            <asp:TextBox ID="txtSuatChieu" runat="server" CssClass="form-control bg-light" ReadOnly="true"></asp:TextBox>
                        </div>

                        <!-- GHẾ -->
                        <div class="col-lg-6 mb-3">
                            <label class="form-label fw-bold">Ghế Đã Đặt</label>
                            <asp:TextBox ID="txtGhe" runat="server" CssClass="form-control bg-light text-primary fw-bold" ReadOnly="true"></asp:TextBox>
                        </div>

                        <!-- GIÁ VÉ -->
                        <div class="col-lg-6 mb-3">
                            <label class="form-label fw-bold">Tổng Tiền (Sau Voucher)</label>
                            <asp:TextBox ID="txtGiaVe" runat="server" CssClass="form-control bg-light text-success fw-bold" ReadOnly="true"></asp:TextBox>
                        </div>

                        <!-- NGÀY ĐẶT -->
                        <div class="col-lg-6 mb-3">
                            <label class="form-label fw-bold">Ngày Đặt</label>
                            <asp:TextBox ID="txtNgayDat" runat="server" CssClass="form-control bg-light" ReadOnly="true"></asp:TextBox>
                        </div>

                        <!-- TRẠNG THÁI -->
                        <div class="col-lg-6 mb-3">
                            <label class="form-label fw-bold text-danger">Trạng Thái (Cho phép thay đổi)</label>
                            <asp:DropDownList ID="ddlTrangThai" runat="server" CssClass="form-select">
                                <asp:ListItem Text="Chưa thanh toán" Value="0"></asp:ListItem>
                                <asp:ListItem Text="Đã thanh toán" Value="1"></asp:ListItem>
                                <asp:ListItem Text="Đã hủy" Value="2"></asp:ListItem>
                            </asp:DropDownList>
                        </div>
                    </div>
                </div>

                <div class="modal-footer">
                    <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Đóng</button>
                    <asp:Button ID="btnCapNhat" runat="server" Text="Lưu Cập Nhật" CssClass="btn btn-primary" OnClick="btnCapNhat_Click" />
                </div>
            </div>
        </div>
    </div>

    <!-- Script mở Modal -->
    <script type="text/javascript">
        function openModal() {
            var myModal = new bootstrap.Modal(document.getElementById('capNhatModal'));
            myModal.show();
        }
    </script>
</asp:Content>