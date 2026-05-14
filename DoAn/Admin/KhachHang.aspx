<%@ Page Language="C#" MasterPageFile="~/Admin/Admin.Master" AutoEventWireup="true" CodeBehind="KhachHang.aspx.cs" Inherits="DoAn.Admin.KhachHang" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <div class="container">
        <asp:HiddenField ID="hdMaKhachHang" runat="server" />
        <div class="row">
            <div class="col-lg-12">
                <div class="card radius-10 border-top border-0 border-3 border-info">
                    <div class="card-header d-flex justify-content-between align-items-center">
                        <h4 class="mt-2"><b>DANH SÁCH KHÁCH HÀNG</b></h4>
                        <asp:Button ID="btnMoModalAdd" runat="server" Text="Thêm Khách Hàng" CssClass="btn btn-primary" OnClick="btnMoModalAdd_Click" />
                    </div>
                    <div class="card-body table-responsive">
                        <table class="table table-bordered table-hover align-middle">
                            <thead>
                                <tr class="bg-primary text-light text-nowrap text-center">
                                    <th>#</th>
                                    <th>Họ Và Tên</th>
                                    <th>Email</th>
                                    <th>Số Điện Thoại</th>
                                    <th>Ngày Sinh</th>
                                    <th>CCCD</th>
                                    <th>Trạng Thái</th>
                                    <th>Action</th>
                                </tr>
                            </thead>
                            <tbody>
                                <asp:Repeater ID="rptKhachHang" runat="server">
                                    <ItemTemplate>
                                        <tr class="text-center">
                                            <td><%# Container.ItemIndex + 1 %></td>
                                            <td class="text-start"><%# Eval("HoTen") %></td>
                                            <td><%# Eval("Email") %></td>
                                            <td><%# Eval("SoDienThoai") %></td>
                                            <td><%# Eval("NgaySinh", "{0:dd/MM/yyyy}") %></td>
                                            <td><%# Eval("CCCD") %></td>
                                            <td>
                                                <span class='badge <%# Eval("TrangThai").ToString() == "1" ? "bg-success" : "bg-warning" %>'>
                                                    <%# Eval("TrangThai").ToString() == "1" ? "Hoạt Động" : "Tạm Khóa" %>
                                                </span>
                                            </td>
                                            <td class="text-nowrap">
                                                <asp:LinkButton ID="btnEdit" runat="server" CssClass="btn btn-sm btn-success" CommandArgument='<%# Eval("MaNguoiDung") %>' OnClick="btnEdit_Click">Sửa</asp:LinkButton>
                                                <asp:LinkButton ID="btnDelete" runat="server" CssClass="btn btn-sm btn-danger ms-1" CommandArgument='<%# Eval("MaNguoiDung") %>' OnClick="btnDelete_Click" OnClientClick="return confirm('Xóa khách hàng này?');">Xóa</asp:LinkButton>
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

        <!-- Modal Thêm/Sửa -->
        <div class="modal fade" id="khModal" tabindex="-1" aria-hidden="true">
            <div class="modal-dialog modal-lg">
                <div class="modal-content">
                    <div class="modal-header bg-primary text-white">
                        <h5 class="modal-title"><asp:Literal ID="ltrTitle" runat="server" Text="KHÁCH HÀNG"></asp:Literal></h5>
                        <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal"></button>
                    </div>
                    <div class="modal-body">
                        <div class="row g-3">
                            <div class="col-md-6">
                                <label class="form-label fw-bold">Họ Và Tên</label>
                                <asp:TextBox ID="txtHoTen" runat="server" CssClass="form-control"></asp:TextBox>
                            </div>
                            <div class="col-md-6">
                                <label class="form-label fw-bold">Email</label>
                                <asp:TextBox ID="txtEmail" runat="server" CssClass="form-control"></asp:TextBox>
                            </div>
                            <div class="col-md-6">
                                <label class="form-label fw-bold">Mật Khẩu (Để trống nếu không đổi)</label>
                                <asp:TextBox ID="txtMatKhau" runat="server" CssClass="form-control" TextMode="Password"></asp:TextBox>
                            </div>
                            <div class="col-md-6">
                                <label class="form-label fw-bold">Số Điện Thoại</label>
                                <asp:TextBox ID="txtSDT" runat="server" CssClass="form-control"></asp:TextBox>
                            </div>
                            <div class="col-md-6">
                                <label class="form-label fw-bold">Ngày Sinh</label>
                                <asp:TextBox ID="txtNgaySinh" runat="server" CssClass="form-control" TextMode="Date"></asp:TextBox>
                            </div>
                            <div class="col-md-6">
                                <label class="form-label fw-bold">CCCD</label>
                                <asp:TextBox ID="txtCCCD" runat="server" CssClass="form-control"></asp:TextBox>
                            </div>
                            <div class="col-md-6">
                                <label class="form-label fw-bold">Trạng Thái</label>
                                <asp:DropDownList ID="ddlTrangThai" runat="server" CssClass="form-select">
                                    <asp:ListItem Text="Hoạt Động" Value="1"></asp:ListItem>
                                    <asp:ListItem Text="Tạm Khóa" Value="0"></asp:ListItem>
                                </asp:DropDownList>
                            </div>
                        </div>
                    </div>
                    <div class="modal-footer">
                        <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Đóng</button>
                        <asp:Button ID="btnLuu" runat="server" Text="Lưu thông tin" CssClass="btn btn-primary" OnClick="btnLuu_Click" />
                    </div>
                </div>
            </div>
        </div>
    </div>
    <script>function openModal() { new bootstrap.Modal(document.getElementById('khModal')).show(); }</script>
</asp:Content>