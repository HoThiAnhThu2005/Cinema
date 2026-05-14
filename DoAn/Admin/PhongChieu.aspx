<%@ Page Language="C#" MasterPageFile="~/Admin/Admin.Master" AutoEventWireup="true" CodeBehind="PhongChieu.aspx.cs" Inherits="DoAn.Admin.PhongChieu" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <div class="container">
        <asp:HiddenField ID="hdMaPhong" runat="server" />
        <div class="row">
            <div class="col-lg-12">
                <div class="card radius-10 border-top border-0 border-3 border-info">
                    <div class="card-header d-flex justify-content-between">
                        <h4 class="mt-2"><b>DANH SÁCH PHÒNG CHIẾU</b></h4>
                        <asp:LinkButton ID="btnMoThem" runat="server" CssClass="btn btn-primary" OnClick="btnMoThem_Click">
                            <i class="fa-solid fa-plus"></i> Thêm phòng chiếu
                        </asp:LinkButton>
                    </div>

                    <div class="card-body table-responsive">
                        <table class="table table-bordered table-hover align-middle">
                            <thead>
                                <tr class="bg-primary text-light text-nowrap text-center">
                                    <th>#</th>
                                    <th>Tên Phòng Chiếu</th>
                                    <th>Số Hàng Dọc</th>
                                    <th>Số Hàng Ngang</th>
                                    <th>Tổng Ghế</th>
                                    <th>Trạng Thái</th>
                                    <th>Thao tác</th>
                                </tr>
                            </thead>
                            <tbody>
                                <asp:Repeater ID="rptPhongChieu" runat="server">
                                    <ItemTemplate>
                                        <tr class="text-center">
                                            <td><%# Container.ItemIndex + 1 %></td>
                                            <td><%# Eval("TenPhong") %></td>
                                            <td><%# Eval("HangDoc") %></td>
                                            <td><%# Eval("HangNgang") %></td>
                                            <td class="fw-bold text-primary"><%# Convert.ToInt32(Eval("HangDoc")) * Convert.ToInt32(Eval("HangNgang")) %></td>
                                            <td>
                                                <span class='badge <%# Eval("TrangThai").ToString() == "1" ? "bg-success" : "bg-danger" %>'>
                                                    <%# Eval("TrangThai").ToString() == "1" ? "Hoạt động" : "Ngừng hoạt động" %>
                                                </span>
                                            </td>
                                            <td class="text-nowrap">
                                                <asp:LinkButton ID="btnAutoGhe" runat="server" CssClass="btn btn-sm btn-warning" 
                                                    CommandArgument='<%# Eval("MaPhong") %>' OnClick="btnAutoGhe_Click">
                                                    <i class="fa-solid fa-couch"></i> Tạo Ghế Auto
                                                </asp:LinkButton>
                                                <asp:LinkButton ID="btnEdit" runat="server" CssClass="btn btn-sm btn-info text-light ms-1" 
                                                    CommandArgument='<%# Eval("MaPhong") %>' OnClick="btnEdit_Click">Sửa</asp:LinkButton>
                                                <asp:LinkButton ID="btnDelete" runat="server" CssClass="btn btn-sm btn-danger ms-1" 
                                                    OnClientClick="return confirm('Xóa phòng này sẽ mất toàn bộ dữ liệu ghế liên quan. Bạn chắc chắn chứ?');"
                                                    CommandArgument='<%# Eval("MaPhong") %>' OnClick="btnDelete_Click">Xóa</asp:LinkButton>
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

        <!-- MODAL THÊM / SỬA PHÒNG -->
        <div class="modal fade" id="phongModal" tabindex="-1" aria-hidden="true">
            <div class="modal-dialog">
                <div class="modal-content">
                    <div class="modal-header bg-primary text-white">
                        <h5 class="modal-title"><asp:Literal ID="ltrTitle" runat="server" Text="THÔNG TIN PHÒNG"></asp:Literal></h5>
                        <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal"></button>
                    </div>
                    <div class="modal-body">
                        <div class="mb-3">
                            <label class="form-label fw-bold">Tên phòng chiếu</label>
                            <asp:TextBox ID="txtTenPhong" runat="server" CssClass="form-control" placeholder="Ví dụ: Phòng 01"></asp:TextBox>
                        </div>
                        <div class="row">
                            <div class="col-md-6 mb-3">
                                <label class="form-label fw-bold">Số hàng dọc (A-Z)</label>
                                <asp:TextBox ID="txtHangDoc" runat="server" TextMode="Number" CssClass="form-control" placeholder="VD: 10"></asp:TextBox>
                            </div>
                            <div class="col-md-6 mb-3">
                                <label class="form-label fw-bold">Số hàng ngang (1-20)</label>
                                <asp:TextBox ID="txtHangNgang" runat="server" TextMode="Number" CssClass="form-control" placeholder="VD: 8"></asp:TextBox>
                            </div>
                        </div>
                        <div class="mb-3">
                            <label class="form-label fw-bold">Trạng thái</label>
                            <asp:DropDownList ID="ddlTrangThai" runat="server" CssClass="form-select">
                                <asp:ListItem Text="Hoạt động" Value="1"></asp:ListItem>
                                <asp:ListItem Text="Ngưng hoạt động" Value="0"></asp:ListItem>
                            </asp:DropDownList>
                        </div>
                    </div>
                    <div class="modal-footer">
                        <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Đóng</button>
                        <asp:Button ID="btnLuu" runat="server" Text="Lưu dữ liệu" CssClass="btn btn-primary" OnClick="btnLuu_Click" />
                    </div>
                </div>
            </div>
        </div>
    </div>

    <script>
        function openModal() {
            var myModal = new bootstrap.Modal(document.getElementById('phongModal'));
            myModal.show();
        }
    </script>
</asp:Content>