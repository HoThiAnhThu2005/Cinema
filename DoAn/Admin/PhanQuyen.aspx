<%@ Page Language="C#" MasterPageFile="~/Admin/Admin.Master" AutoEventWireup="true" CodeBehind="PhanQuyen.aspx.cs" Inherits="DoAn.Admin.PhanQuyen" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <div class="container-fluid">
        <!-- Lưu trữ ID Chức vụ đang được chọn để phân quyền -->
        <asp:HiddenField ID="hdMaChucVuDangChon" runat="server" />
        <asp:HiddenField ID="hdMaChucVuSua" runat="server" />

        <div class="rbac-container row g-0 rounded-4 overflow-hidden shadow-lg" style="min-height: 80vh;">
            
            <!-- CỘT TRÁI: DANH SÁCH CHỨC VỤ -->
            <div class="col-lg-4 text-white d-flex flex-column border-end border-secondary" style="background: #3A3E44; min-height: 100vh;">
                <!-- Tiêu đề -->
                <div class="px-3 pt-4">
                    <div class="d-flex align-items-center mb-3">
                        <i class="fa-solid fa-user-shield fa-lg text-primary"></i>
                        <span class="ms-3 fa-lg text-primary fw-bold">VAI TRÒ (ROLES)</span>
                    </div>
                    <span class="fa-xs text-secondary">Quản lý các nhóm quyền truy cập</span>
                    <hr />
                </div>

                <!-- Tìm kiếm -->
                <div class="px-3 mb-3">
                    <div class="input-group input-group-sm">
                        <span class="input-group-text bg-secondary border-0 text-white"><i class="fa-solid fa-search"></i></span>
                        <asp:TextBox ID="txtTimKiem" runat="server" CssClass="form-control bg-secondary border-0 text-white" placeholder="Tìm chức vụ..."></asp:TextBox>
                    </div>
                </div>

                <!-- DANH SÁCH CHỨC VỤ -->
                <div class="flex-grow-1 overflow-auto px-3">
                    <asp:Repeater ID="rptChucVu" runat="server" OnItemCommand="rptChucVu_ItemCommand">
                        <ItemTemplate>
                            <!-- Click vào vùng div để chọn chức vụ -->
                            <div class='card border-0 mb-3 w-100 <%# Eval("MaChucVu").ToString() == hdMaChucVuDangChon.Value ? "bg-secondary" : "" %>' 
                                 style="background: #212529; transition: 0.3s;">
                                
                                <div class="card-body p-2 d-flex align-items-center">
                                    <asp:LinkButton runat="server" CommandName="SelectRole" CommandArgument='<%# Eval("MaChucVu") %>' CssClass="d-flex align-items-center text-decoration-none flex-grow-1">
                                        <div class="text-white flex-shrink-0 d-flex justify-content-center align-items-center rounded-circle bg-primary fw-bold" style="width: 40px; height: 40px;">
                                            <%# Eval("TenChucVu").ToString().Substring(0, 1) %>
                                        </div>
                                        <div class="d-flex flex-column ms-3">
                                            <span class="text-white fw-bold"><%# Eval("TenChucVu") %></span>
                                            <div class="mt-1">
                                                <span class='small <%# Eval("TrangThai").ToString() == "1" ? "text-success" : "text-warning" %>'>
                                                    <%# Eval("TrangThai").ToString() == "1" ? "Hoạt động" : "Tạm ngưng" %>
                                                </span>
                                            </div>
                                        </div>
                                    </asp:LinkButton>

                                    <!-- Nút Sửa / Xóa -->
                                    <div class="d-flex flex-column ms-2 align-items-end">
                                        <asp:LinkButton runat="server" CommandName="EditRole" CommandArgument='<%# Eval("MaChucVu") %>' CssClass="mb-2 text-info"><i class="fa-solid fa-pen"></i></asp:LinkButton>
                                        <asp:LinkButton runat="server" CommandName="DeleteRole" CommandArgument='<%# Eval("MaChucVu") %>' CssClass="text-danger" OnClientClick="return confirm('Xóa chức vụ này?');"><i class="fa-regular fa-trash-can"></i></asp:LinkButton>
                                    </div>
                                </div>

                            </div>
                        </ItemTemplate>
                    </asp:Repeater>
                </div>

                <!-- THÊM MỚI -->
                <div class="p-3 mt-auto border-top border-secondary">
                    <button type="button" class="btn btn-outline-primary w-100" data-bs-toggle="modal" data-bs-target="#themmoiModal">
                        <i class="fa-solid fa-plus me-2"></i>Thêm chức vụ mới
                    </button>
                </div>
            </div>

            <!-- CỘT PHẢI: PHÂN QUYỀN (PERMISSIONS) -->
            <div class="col-lg-8 bg-light d-flex flex-column">
                <div class="d-flex justify-content-between">
                    <h5 class="mb-0 ms-3 mt-4">
                        <b>Cấp quyền cho:</b>
                        <span class="text-danger ms-2"><asp:Label ID="lblChucVuDangChon" runat="server" Text="Chưa chọn"></asp:Label></span>
                    </h5>
                    <div class="d-flex align-items-center mt-3 me-5" style="gap: 15px;">
                        <div class="text-center">
                            <div style="color: limegreen;" class="fs-5 fw-bold"><asp:Label ID="lblDaCap" runat="server" Text="0"></asp:Label></div>
                            <div class="text-secondary small">Đã cấp</div>
                        </div>
                        <span style="border-left: 1px solid #ccc; height: 30px;"></span>
                        <div class="text-center">
                            <div class="text-secondary fs-5 fw-bold"><asp:Label ID="lblTongChucNang" runat="server" Text="0"></asp:Label></div>
                            <div class="text-secondary small">Hệ thống</div>
                        </div>
                    </div>
                </div>
                <hr />

                <div class="row px-3">
                    <!-- KHO CHỨC NĂNG (Chưa cấp) -->
                    <div class="col-lg-6 border-end">
                        <span class="text-secondary fw-bold mb-3 d-block">Kho chức năng (Click để thêm <i class="fa-solid fa-arrow-right"></i>)</span>
                        <div class="d-flex flex-column align-items-center">
                            <asp:Repeater ID="rptKhoChucNang" runat="server" OnItemCommand="rptKhoChucNang_ItemCommand">
                                <ItemTemplate>
                                    <div class="card shadow-sm border-0 mb-3 w-100" style="height: 55px; border-radius: 8px;">
                                        <div class="d-flex align-items-center justify-content-between h-100 px-3">
                                            <div class="d-flex align-items-center">
                                                <i class="fa-solid <%# Eval("Icon") %> text-primary me-3"></i>
                                                <span class="fw-bold text-dark"><%# Eval("TenChucNang") %></span>
                                            </div>
                                            <!-- Nút Thêm Quyền -->
                                            <asp:LinkButton runat="server" CommandName="AddPermission" CommandArgument='<%# Eval("MaChucNang") %>' CssClass="text-primary">
                                                <i class="fa-solid fa-circle-plus fa-lg"></i>
                                            </asp:LinkButton>
                                        </div>
                                    </div>
                                </ItemTemplate>
                            </asp:Repeater>
                        </div>
                    </div>

                    <!-- QUYỀN ĐANG KÍCH HOẠT (Đã cấp) -->
                    <div class="col-lg-6">
                        <span class="fw-bold mb-3 d-block" style="color: limegreen;">Quyền đang sở hữu</span>
                        <div class="d-flex flex-column align-items-center">
                            <asp:Repeater ID="rptQuyenDaCap" runat="server" OnItemCommand="rptQuyenDaCap_ItemCommand">
                                <ItemTemplate>
                                    <div class="card border-0 mb-3 w-100" style="border-left: 4px solid limegreen; border-radius: 8px; box-shadow: 0 2px 5px rgba(0,0,0,0.05); height: 55px;">
                                        <div class="card-body p-0 d-flex align-items-center justify-content-between h-100 px-3">
                                            <div class="d-flex align-items-center text-truncate me-3">
                                                <i class="fa-solid <%# Eval("Icon") %> me-3" style="color: limegreen;"></i>
                                                <span class="fw-bold"><%# Eval("TenChucNang") %></span>
                                            </div>
                                            <!-- Nút Xóa Quyền -->
                                            <asp:LinkButton runat="server" CommandName="RemovePermission" CommandArgument='<%# Eval("MaChucNang") %>' CssClass="text-danger">
                                                <i class="fa-solid fa-circle-minus fa-lg"></i>
                                            </asp:LinkButton>
                                        </div>
                                    </div>
                                </ItemTemplate>
                            </asp:Repeater>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <!-- MODAL THÊM/SỬA CHỨC VỤ -->
    <div class="modal fade" id="themmoiModal" tabindex="-1">
        <div class="modal-dialog modal-dialog-centered">
            <div class="modal-content border-0 shadow-lg rounded-4">
                <div class="modal-header text-white" style="background: linear-gradient(135deg,#667eea 0%,#764ba2 100%);">
                    <h5 class="modal-title fw-bold"><asp:Literal ID="ltrModalTitle" runat="server" Text="Thêm Chức Vụ"></asp:Literal></h5>
                    <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal"></button>
                </div>
                <div class="modal-body p-4">
                    <div class="mb-3">
                        <label class="form-label fw-bold text-secondary">Tên chức vụ</label>
                        <!-- Thêm onkeyup để tự động sinh Slug -->
                        <asp:TextBox ID="txtTenChucVu" runat="server" CssClass="form-control" placeholder="Nhập tên chức vụ" onkeyup="generateSlug(this.value)"></asp:TextBox>
                    </div>
                    <div class="mb-3">
                        <label class="form-label fw-bold text-secondary">Mã tham chiếu (Slug)</label>
                        <asp:TextBox ID="txtSlug" runat="server" CssClass="form-control bg-light" ReadOnly="true"></asp:TextBox>
                    </div>
                    <div class="mb-2">
                        <label class="form-label fw-bold text-secondary">Trạng thái</label>
                        <asp:RadioButtonList ID="rblTrangThai" runat="server" RepeatDirection="Horizontal" CssClass="d-flex gap-4">
                            <asp:ListItem Text="Hoạt động" Value="1" Selected="True"></asp:ListItem>
                            <asp:ListItem Text="Tạm dừng" Value="0"></asp:ListItem>
                        </asp:RadioButtonList>
                    </div>
                </div>
                <div class="modal-footer bg-light border-top-0">
                    <button type="button" class="btn btn-light" data-bs-dismiss="modal">Đóng</button>
                    <asp:Button ID="btnLuu" runat="server" Text="Lưu dữ liệu" CssClass="btn text-white" Style="background: linear-gradient(135deg,#667eea 0%,#764ba2 100%);" OnClick="btnLuu_Click" />
                </div>
            </div>
        </div>
    </div>

    <script type="text/javascript">
        function openModal() {
            var myModal = new bootstrap.Modal(document.getElementById('themmoiModal'));
            myModal.show();
        }

        function generateSlug(text) {
            let slug = text.toLowerCase()
                .normalize('NFD')
                .replace(/[\u0300-\u036f]/g, "")
                .replace(/đ/g, "d")
                .replace(/[^a-z0-9 -]/g, "")
                .replace(/\s+/g, "-")
                .replace(/-+/g, "-");
            document.getElementById('<%= txtSlug.ClientID %>').value = slug;
        }
    </script>
</asp:Content>