<%@ Page Language="C#" MasterPageFile="~/Admin/Admin.Master" AutoEventWireup="true" CodeBehind="PhanQuyen.aspx.cs" Inherits="DoAn.Admin.PhanQuyen" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <div class="container-fluid">
        <div class="rbac-container row g-0 rounded-4 overflow-hidden shadow-lg" style="min-height: 80vh;">
            <!-- CHỨC VỤ -->
            <div class="col-lg-4 text-white d-flex flex-column border-end border-secondary" style="background: #3A3E44; min-height: 100vh;">
                <!-- Tiêu đề -->
                <div class="px-3 pt-4">
                    <div class="d-flex align-items-center mb-3">
                        <i class="fa-solid fa-user-shield fa-lg text-primary"></i>
                        <span class="ms-3 fa-lg text-primary fw-bold">VAI TRÒ</span>
                    </div>
                    <span class="fa-xs text-secondary">Quản lý các nhóm quyền truy cập</span>
                    <hr />
                </div>

                <!-- Tìm kiếm -->
                <div class="px-3 mb-3">
                    <div class="input-group input-group-sm">
                        <span class="input-group-text bg-secondary border-0 text-white">
                            <i class="fa-solid fa-search"></i></span>
                        <asp:TextBox ID="txtTimKiem" runat="server"
                            CssClass="form-control bg-secondary border-0 text-white" placeholder="Tìm chức vụ...">
                        </asp:TextBox>
                    </div>
                </div>

                <!-- DANH SÁCH CHỨC VỤ -->
                <div class="flex-grow-1 overflow-auto px-3">
                    <!-- ADMIN -->
                    <div class="card border-0 mb-3 w-100"
                        style="background: #212529; transition: 0.3s; cursor: pointer;">
                        <div class="card-body p-2 d-flex align-items-center">
                            <div class="text-white flex-shrink-0 d-flex justify-content-center align-items-center rounded-circle bg-secondary"
                                style="width: 40px; height: 40px;">
                                A
                            </div>

                            <div class="d-flex flex-column ms-3 flex-grow-1">
                                <span class="text-white fw-bold">Quản Trị Viên</span>
                                <div class="mt-1">
                                    <span class="text-success small">Hoạt động</span>
                                </div>
                            </div>

                            <div class="d-flex flex-column ms-2 align-items-end">
                                <a href="#" class="mb-2 text-warning"><i class="fa-solid fa-pen"></i></a>
                                <a href="#" class="text-warning"><i class="fa-regular fa-trash-can"></i></a>
                            </div>
                        </div>
                    </div>

                    <!-- NHÂN VIÊN -->
                    <div class="card border-0 mb-3 w-100" style="background: #212529; transition: 0.3s; cursor: pointer;">
                        <div class="card-body p-2 d-flex align-items-center">
                            <div class="text-white flex-shrink-0 d-flex justify-content-center align-items-center rounded-circle bg-secondary"
                                style="width: 40px; height: 40px;">
                                N
                            </div>

                            <div class="d-flex flex-column ms-3 flex-grow-1">
                                <span class="text-white fw-bold">Nhân Viên Bán Vé</span>
                                <div class="mt-1">
                                    <span class="text-success small">Hoạt động</span>
                                </div>
                            </div>

                            <div class="d-flex flex-column ms-2 align-items-end">
                                <a href="#" class="mb-2 text-warning"> <i class="fa-solid fa-pen"></i></a>
                                <a href="#" class="text-warning"><i class="fa-regular fa-trash-can"></i></a>
                            </div>
                        </div>
                    </div>

                    <!-- SOÁT VÉ -->
                    <div class="card border-0 mb-3 w-100" style="background: #212529; transition: 0.3s; cursor: pointer;">
                        <div class="card-body p-2 d-flex align-items-center">
                            <div class="text-white flex-shrink-0 d-flex justify-content-center align-items-center rounded-circle bg-secondary"
                                style="width: 40px; height: 40px;">S</div>
                            <div class="d-flex flex-column ms-3 flex-grow-1">
                                <span class="text-white fw-bold">Nhân Viên Soát Vé </span>
                                <div class="mt-1">
                                    <span class="text-warning small">Tạm dừng </span>
                                </div>
                            </div>
                            <div class="d-flex flex-column ms-2 align-items-end">
                                <a href="#" class="mb-2 text-warning"><i class="fa-solid fa-pen"></i></a>
                                <a href="#" class="text-warning"><i class="fa-regular fa-trash-can"></i></a>
                            </div>
                        </div>
                    </div>
                </div>

                <!-- THÊM MỚI -->
                <div class="p-3 mt-auto border-top border-secondary">
                    <button type="button" class="btn btn-outline-primary w-100" data-bs-toggle="modal" data-bs-target="#themmoiModal">
                        <i class="fa-solid fa-plus me-2"></i>Thêm mới chức vụ
                    </button>
                </div>
            </div>

            <!-- PHÂN QUYỀN -->
            <div class="col-lg-8 bg-light d-flex flex-column">
                <div class="d-flex justify-content-between">
                    <h5 class="mb-0 ms-3 mt-3">
                        <b>Phân Quyền:</b>
                        <span class="text-danger ms-2">
                            <asp:Label ID="lblChucVuDangChon" runat="server" Text="Admin"></asp:Label>
                        </span>
                    </h5>

                    <div class="d-flex align-items-center mt-3 me-5" style="gap: 8px;">
                        <div class="d-flex flex-column align-items-center">
                            <div style="color: limegreen;">
                                <b><asp:Label ID="lblDaCap" runat="server" Text="3"></asp:Label></b>
                            </div>
                            <div class="text-secondary">Đã cấp </div>
                        </div>

                        <span style="border-left: 1px solid #ccc; height: 40px;"></span>
                        <div class="d-flex flex-column align-items-center">
                            <div class="text-secondary">
                                <b><asp:Label ID="lblTongChucNang" runat="server" Text="13"></asp:Label></b>
                            </div>
                            <div class="text-secondary">Hệ thống</div>
                        </div>
                    </div>
                </div>
                <hr />

                <div class="row">
                    <!-- KHO CHỨC NĂNG -->
                    <div class="col-lg-6">
                        <span class="text-secondary fw-bold ms-3">Kho chức năng</span>
                        <div class="d-flex flex-column align-items-center mt-3">
                            <div class="card shadow-sm border-0 mb-3" style="height: 60px; width: 300px; border-radius: 8px;">
                                <div class="d-flex align-items-center justify-content-between h-100 px-4">
                                    <div class="d-flex align-items-center">
                                        <i class="fa-solid fa-layer-group text-primary me-3"></i>
                                        <span class="fw-bold text-dark">Quản Lý Phim</span>
                                    </div>

                                    <a href="#" class="text-primary"><i class="fa-solid fa-circle-arrow-right fa-xl"></i></a>
                                </div>
                            </div>

                            <div class="card shadow-sm border-0 mb-3" style="height: 60px; width: 300px; border-radius: 8px;">
                                <div class="d-flex align-items-center justify-content-between h-100 px-4">
                                    <div class="d-flex align-items-center">
                                        <i class="fa-solid fa-layer-group text-primary me-3"></i>
                                        <span class="fw-bold text-dark">Quản Lý Suất Chiếu</span>
                                    </div>

                                    <a href="#" class="text-primary">
                                        <i class="fa-solid fa-circle-arrow-right fa-xl"></i>
                                    </a>
                                </div>
                            </div>

                            <div class="card shadow-sm border-0 mb-3" style="height: 60px; width: 300px; border-radius: 8px;">
                                <div class="d-flex align-items-center justify-content-between h-100 px-4">
                                    <div class="d-flex align-items-center">
                                        <i class="fa-solid fa-layer-group text-primary me-3"></i>
                                        <span class="fw-bold text-dark">Quản Lý Vé</span>
                                    </div>

                                    <a href="#" class="text-primary"><i class="fa-solid fa-circle-arrow-right fa-xl"></i></a>
                                </div>
                            </div>
                        </div>
                    </div>


                    <!-- QUYỀN ĐANG KÍCH HOẠT -->
                    <div class="col-lg-6">
                        <div class="mb-3 fw-bold" style="color: limegreen;">QUYỀN ĐANG KÍCH HOẠT</div>
                        <div class="card border-0 mb-2" style="border-top: 4px solid limegreen; border-radius: 8px; width: 95%; box-shadow: 0 0 10px rgba(0,0,0,0.05);">
                            <div class="card-body p-3 d-flex align-items-center justify-content-between">
                                <div class="d-flex align-items-center text-truncate me-3">
                                    <i class="fa-solid fa-circle-check me-2" style="color: limegreen;"></i>
                                    <b>Quản Lý Tài Khoản</b>
                                </div>

                                <a href="#" class="text-danger"><i class="fa-solid fa-trash-arrow-up fa-lg"></i></a>
                            </div>
                        </div>

                        <div class="card border-0 mb-2"
                            style="border-top: 4px solid limegreen; border-radius: 8px; width: 95%; box-shadow: 0 0 10px rgba(0,0,0,0.05);">
                            <div class="card-body p-3 d-flex align-items-center justify-content-between">
                                <div class="d-flex align-items-center text-truncate me-3">
                                    <i class="fa-solid fa-circle-check me-2" style="color: limegreen;"></i>
                                    <b>Quản Lý Phòng Chiếu</b>
                                </div>
                                <a href="#" class="text-danger"><i class="fa-solid fa-trash-arrow-up fa-lg"></i></a>
                            </div>
                        </div>
                        <div class="card border-0 mb-2"
                            style="border-top: 4px solid limegreen; border-radius: 8px; width: 95%; box-shadow: 0 0 10px rgba(0,0,0,0.05);">
                            <div class="card-body p-3 d-flex align-items-center justify-content-between">
                                <div class="d-flex align-items-center text-truncate me-3">
                                    <i class="fa-solid fa-circle-check me-2" style="color: limegreen;"></i>
                                    <b>Thống Kê Doanh Thu</b>
                                </div>

                                <a href="#" class="text-danger"><i class="fa-solid fa-trash-arrow-up fa-lg"></i></a>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
    <!-- MODAL THÊM MỚI -->
    <div class="modal fade" id="themmoiModal" tabindex="-1">
        <div class="modal-dialog modal-dialog-centered">
            <div class="modal-content border-0 shadow-lg rounded-4">

                <div class="modal-header text-white" style="background: linear-gradient(135deg,#667eea 0%,#764ba2 100%);">
                    <h5 class="modal-title fw-bold">
                        <i class="fa-solid fa-user-plus me-2"></i>
                        Thêm Chức Vụ
                    </h5>

                    <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal"></button>
                </div>

                <div class="modal-body p-4">
                    <div class="mb-3">
                        <label class="form-label fw-bold text-secondary">Tên chức vụ</label>
                        <asp:TextBox ID="txtTenChucVu" runat="server" CssClass="form-control" placeholder="Nhập tên chức vụ"></asp:TextBox>
                    </div>

                    <div class="mb-3">
                        <label class="form-label fw-bold text-secondary">Slug</label>

                        <asp:TextBox ID="txtSlug" runat="server" CssClass="form-control bg-light" ReadOnly="true"></asp:TextBox>
                    </div>

                    <div class="mb-2">
                        <label class="form-label fw-bold text-secondary">Trạng thái</label>

                        <asp:RadioButtonList ID="rblTrangThai" runat="server" RepeatDirection="Horizontal"
                            RepeatLayout="Flow" CssClass="d-flex gap-4">
                            <asp:ListItem Text="Hoạt động" Value="1" Selected="True"></asp:ListItem>
                            <asp:ListItem Text="Tạm dừng" Value="0"></asp:ListItem>
                        </asp:RadioButtonList>
                    </div>
                </div>

                <div class="modal-footer bg-light border-top-0">
                    <button type="button" class="btn btn-light" data-bs-dismiss="modal">Đóng</button>
                    <asp:Button ID="btnLuu" runat="server" Text="Lưu dữ liệu"
                        CssClass="btn text-white" Style="background: linear-gradient(135deg,#667eea 0%,#764ba2 100%);" />
                </div>
            </div>
        </div>
    </div>

</asp:Content>
