<%@ Page Language="C#" MasterPageFile="~/Admin/Admin.Master" AutoEventWireup="true" CodeBehind="NhanVien.aspx.cs" Inherits="DoAn.Admin.NhanVien" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <div class="container">
        <!-- HiddenField để lưu mã nhân viên khi Cập nhật hoặc Xóa -->
        <asp:HiddenField ID="hdMaNhanVien" runat="server" />

        <div class="row">
            <div class="col-lg-12">
                <div class="card radius-10 border-top border-0 border-3 border-info">
                    <div class="card-header d-flex justify-content-between align-items-center">
                        <h4 class="mt-2"><b>DANH SÁCH NHÂN VIÊN</b></h4>
                        <asp:LinkButton ID="btnMoThem" runat="server" CssClass="btn btn-primary" OnClick="btnMoThem_Click">
                            <i class="fa-solid fa-plus"></i> Thêm nhân viên
                        </asp:LinkButton>
                    </div>

                    <div class="card-body table-responsive">
                        <table class="table table-bordered table-hover align-middle">
                            <thead>
                                <tr class="bg-primary text-light text-nowrap text-center">
                                    <th>#</th>
                                    <th>Họ Và Tên</th>
                                    <th>Email</th>
                                    <th>Số Điện Thoại</th>
                                    <th>Địa Chỉ</th>
                                    <th>Ngày Sinh</th>
                                    <th>Chức Vụ</th>
                                    <th>Trạng Thái</th>
                                    <th>Thao tác</th>
                                </tr>
                            </thead>
                            <tbody>
                                <asp:Repeater ID="rptNhanVien" runat="server">
                                    <ItemTemplate>
                                        <tr class="text-center text-nowrap">
                                            <td><%# Container.ItemIndex + 1 %></td>
                                            <td class="text-start fw-bold"><%# Eval("HoTen") %></td>
                                            <td><%# Eval("Email") %></td>
                                            <td><%# Eval("SoDienThoai") %></td>
                                            <td class="text-start text-wrap" style="max-width: 200px;"><%# Eval("DiaChi") %></td>
                                            <td><%# Eval("NgaySinh", "{0:dd/MM/yyyy}") %></td>
                                            <td class="fw-bold text-primary"><%# Eval("TenChucVu") %></td>
                                            <td>
                                                <span class='badge <%# Eval("TrangThai").ToString() == "1" ? "bg-success" : "bg-secondary" %>'>
                                                    <%# Eval("TrangThai").ToString() == "1" ? "Hoạt động" : "Tạm tắt" %>
                                                </span>
                                            </td>
                                            <td>
                                                <asp:LinkButton ID="btnEdit" runat="server" CssClass="btn btn-sm btn-info text-light" 
                                                    CommandArgument='<%# Eval("MaNguoiDung") %>' OnClick="btnEdit_Click">
                                                    <i class="fa-solid fa-pen-to-square"></i> Sửa
                                                </asp:LinkButton>
                                                <asp:LinkButton ID="btnDelete" runat="server" CssClass="btn btn-sm btn-danger ms-1" 
                                                    OnClientClick="return confirm('Bạn có chắc chắn muốn xóa nhân viên này?');"
                                                    CommandArgument='<%# Eval("MaNguoiDung") %>' OnClick="btnDelete_Click">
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

        <!-- MODAL THÊM / CẬP NHẬT NHÂN VIÊN -->
        <div class="modal fade" id="nhanVienModal" tabindex="-1" aria-hidden="true">
            <div class="modal-dialog modal-lg">
                <div class="modal-content">
                    <div class="modal-header bg-primary text-white">
                        <h5 class="modal-title"><asp:Literal ID="ltrTitle" runat="server" Text="THÊM NHÂN VIÊN MỚI"></asp:Literal></h5>
                        <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal"></button>
                    </div>

                    <div class="modal-body">
                        <div class="row g-3">
                            <div class="col-md-6">
                                <label class="form-label fw-bold">Họ Và Tên</label>
                                <asp:TextBox ID="txtHoTen" runat="server" CssClass="form-control" placeholder="Nhập họ và tên"></asp:TextBox>
                            </div>

                            <div class="col-md-6">
                                <label class="form-label fw-bold">Email</label>
                                <asp:TextBox ID="txtEmail" runat="server" TextMode="Email" CssClass="form-control" placeholder="Nhập email"></asp:TextBox>
                            </div>

                            <div class="col-md-6">
                                <label class="form-label fw-bold">Mật Khẩu (Để trống nếu không đổi)</label>
                                <asp:TextBox ID="txtMatKhau" runat="server" TextMode="Password" CssClass="form-control" placeholder="Nhập mật khẩu"></asp:TextBox>
                            </div>

                            <div class="col-md-6">
                                <label class="form-label fw-bold">Số Điện Thoại</label>
                                <asp:TextBox ID="txtSoDienThoai" runat="server" CssClass="form-control" placeholder="Nhập SĐT"></asp:TextBox>
                            </div>

                            <div class="col-md-6">
                                <label class="form-label fw-bold">Ngày Sinh</label>
                                <asp:TextBox ID="txtNgaySinh" runat="server" TextMode="Date" CssClass="form-control"></asp:TextBox>
                            </div>

                            <div class="col-md-6">
                                <label class="form-label fw-bold">Số CCCD</label>
                                <asp:TextBox ID="txtCCCD" runat="server" CssClass="form-control" placeholder="Nhập CCCD"></asp:TextBox>
                            </div>

                            <div class="col-md-12">
                                <label class="form-label fw-bold">Địa Chỉ</label>
                                <asp:TextBox ID="txtDiaChi" runat="server" CssClass="form-control" placeholder="Nhập địa chỉ"></asp:TextBox>
                            </div>

                            <div class="col-md-6">
                                <label class="form-label fw-bold">Chức Vụ</label>
                                <asp:DropDownList ID="ddlChucVu" runat="server" CssClass="form-select"></asp:DropDownList>
                            </div>

                            <div class="col-md-6">
                                <label class="form-label fw-bold">Trạng Thái</label>
                                <asp:DropDownList ID="ddlTrangThai" runat="server" CssClass="form-select">
                                    <asp:ListItem Text="Hoạt động" Value="1"></asp:ListItem>
                                    <asp:ListItem Text="Tạm tắt" Value="0"></asp:ListItem>
                                </asp:DropDownList>
                            </div>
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

    <!-- Script gọi Modal -->
    <script type="text/javascript">
        function openModal() {
            var myModal = new bootstrap.Modal(document.getElementById('nhanVienModal'));
            myModal.show();
        }
    </script>
</asp:Content>