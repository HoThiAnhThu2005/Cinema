<%@ Page Language="C#" MasterPageFile="~/Admin/Admin.Master" AutoEventWireup="true" CodeBehind="SuatChieu.aspx.cs" Inherits="DoAn.Admin.SuatChieu" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <div class="container">
        <div class="row">
            <div class="col-lg-12">
                <div class="card radius-10 border-top border-0 border-3 border-info">
                    <!-- Header -->
                    <div class="card-header d-flex justify-content-between">
                        <h4 class="mt-2"><b>DANH SÁCH SUẤT CHIẾU</b></h4>
                        <button type="button" class="btn btn-primary" data-bs-toggle="modal" data-bs-target="#addModal">Thêm phim</button>
                    </div>

                    <!-- Body -->
                    <div class="card-body table-responsive">
                        <!-- Table -->
                        <div class="table-responsive">
                            <table class="table table-bordered table-hover">
                                <thead>
                                    <tr class="bg-primary text-light text-nowrap">
                                        <th class="text-center">#</th>
                                        <th class="text-center">Tên Phim</th>
                                        <th class="text-center">Phòng Chiếu</th>
                                        <th class="text-center">Ngày Chiếu</th>
                                        <th class="text-center">Giờ Bắt Đầu</th>
                                        <th class="text-center">Giờ Kết Thúc</th>
                                        <th class="text-center">Trạng Thái</th>
                                        <th class="text-center">Action</th>
                                    </tr>
                                </thead>
                                <tbody>

                                    <tr>
                                        <th class="align-middle text-center">1</th>
                                        <td class="align-middle text-wrap">Địa Đạo: Mặt Trời Trong Bóng Tối</td>
                                        <td class="align-middle text-center">Phòng 3</td>
                                        <td class="align-middle">13-5-2026</td>
                                        <td class="align-middle text-center">15:30</td>
                                        <td class="align-middle text-center">17:30</td>

                                        <td class="align-middle text-center text-nowrap" style="width: 140px;">
                                            <button type="button" class="btn btn-success w-100 text-light">Đang Chiếu</button>
                                        </td>

                                        <td class="align-middle text-center text-nowrap" style="width: 220px;">
                                            <button type="button" class="btn btn-secondary me-2" data-bs-toggle="modal" data-bs-target="#chiTietModal">
                                                Tạo Vé</button>

                                            <button type="button" class="btn btn-info text-light me-2"
                                                data-bs-toggle="modal" data-bs-target="#updateModal">
                                                Cập nhật</button>

                                            <button type="button" class="btn btn-danger" data-bs-toggle="modal" data-bs-target="#deleteModal">Xóa </button>
                                        </td>
                                    </tr>

                                    <tr>
                                        <th class="align-middle text-center">2</th>
                                        <td class="align-middle text-wrap">Truy Tìm Long Vương</td>
                                        <td class="align-middle text-center">Phòng 1</td>
                                        <td class="align-middle">17-5-2026</td>
                                        <td class="align-middle text-center">14:30</td>
                                        <td class="align-middle text-center">16:30</td>

                                        <td class="align-middle text-center text-nowrap" style="width: 140px;">
                                            <button type="button" class="btn btn-secondary w-100 text-light">Tạm Ẩn</button>
                                        </td>

                                        <td class="align-middle text-center text-nowrap" style="width: 220px;">
                                            <button type="button" class="btn btn-warning me-2" data-bs-toggle="modal" data-bs-target="#chiTietModal">
                                                Tạo Vé</button>

                                            <button type="button" class="btn btn-info text-light me-2"
                                                data-bs-toggle="modal" data-bs-target="#updateModal">
                                                Cập nhật</button>

                                            <button type="button" class="btn btn-danger" data-bs-toggle="modal" data-bs-target="#deleteModal">Xóa </button>
                                        </td>
                                    </tr>
                                </tbody>
                            </table>
                        </div>
                    </div>
                </div>
            </div>
        </div>

        <!-- ================= MODAL THÊM ================= -->

        <div class="modal fade" id="addModal" tabindex="-1">
            <div class="modal-dialog modal-xl">
                <div class="modal-content">
                    <div class="modal-header">
                        <h5 class="modal-title">Thêm Suất Chiếu Mới</h5>
                        <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
                    </div>

                    <div class="modal-body">
                        <div class="row">
                            <!-- PHIM -->
                            <div class="col-md-6 mb-3">
                                <label class="form-label">Phim</label>
                                <asp:TextBox ID="txtTenPhim" runat="server" CssClass="form-control"></asp:TextBox>
                            </div>

                            <!-- PHÒNG -->
                            <div class="col-md-6 mb-3">
                                <label class="form-label">Phòng Chiếu</label>
                                <asp:DropDownList ID="ddlPhong" runat="server" CssClass="form-select"></asp:DropDownList>
                            </div>

                            <!-- GIỜ BẮT ĐẦU -->
                            <div class="col-md-6 mb-3">
                                <label class="form-label">Giờ Bắt Đầu</label>
                                <asp:TextBox ID="txtGioBD" runat="server" CssClass="form-control" TextMode="Time"></asp:TextBox>
                            </div>

                            <!-- GIỜ KẾT THÚC -->
                            <div class="col-md-6 mb-3">
                                <label class="form-label">Giờ Kết Thúc</label>
                                <asp:TextBox ID="txtGioKT" runat="server" CssClass="form-control" TextMode="Time"></asp:TextBox>
                            </div>

                            <!-- NGÀY CHIẾU -->
                            <div class="col-md-6 mb-3">
                                <label class="form-label">Ngày Chiếu</label>
                                <asp:TextBox ID="txtNgayChieu" runat="server" CssClass="form-control" TextMode="Date"></asp:TextBox>
                            </div>

                            <!-- TÌNH TRẠNG -->
                            <div class="col-md-6 mb-3">
                                <label class="form-label">Tình Trạng</label>
                                <asp:DropDownList ID="ddlTrangThai" runat="server" CssClass="form-select">
                                    <asp:ListItem Value="1">Hoạt Động</asp:ListItem>
                                    <asp:ListItem Value="0">Đã Hủy</asp:ListItem>
                                </asp:DropDownList>
                            </div>

                        </div>
                    </div>

                    <div class="modal-footer">
                        <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Đóng </button>
                        <asp:Button ID="btnThemMoi" runat="server" Text="Thêm mới" CssClass="btn btn-primary" />
                    </div>
                </div>
            </div>
        </div>

        <!-- ================= MODAL UPDATE ================= -->

        <div class="modal fade" id="updateModal" tabindex="-1">
            <div class="modal-dialog modal-xl">
                <div class="modal-content">
                    <div class="modal-header">
                        <h5 class="modal-title">Cập Nhật Thông Tin Suất Chiếu</h5>
                        <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
                    </div>

                    <div class="modal-body">
                        <div class="row">
                            <!-- PHIM -->
                            <div class="col-md-6 mb-3">
                                <label class="form-label">Phim</label>
                               <asp:TextBox ID="txtPhim" runat="server" CssClass="form-control"></asp:TextBox>
                            </div>

                            <!-- PHÒNG -->
                            <div class="col-md-6 mb-3">
                                <label class="form-label">Phòng Chiếu</label>
                                <asp:DropDownList ID="DropDownList2" runat="server" CssClass="form-select"></asp:DropDownList>
                            </div>

                            <!-- GIỜ BẮT ĐẦU -->
                            <div class="col-md-6 mb-3">
                                <label class="form-label">Giờ Bắt Đầu</label>
                                <asp:TextBox ID="TextBox1" runat="server" CssClass="form-control" TextMode="Time"></asp:TextBox>
                            </div>

                            <!-- GIỜ KẾT THÚC -->
                            <div class="col-md-6 mb-3">
                                <label class="form-label">Giờ Kết Thúc</label>
                                <asp:TextBox ID="TextBox2" runat="server" CssClass="form-control" TextMode="Time"></asp:TextBox>
                            </div>

                            <!-- NGÀY CHIẾU -->
                            <div class="col-md-6 mb-3">
                                <label class="form-label">Ngày Chiếu</label>
                                <asp:TextBox ID="TextBox3" runat="server" CssClass="form-control" TextMode="Date"></asp:TextBox>
                            </div>

                            <!-- TÌNH TRẠNG -->
                            <div class="col-md-6 mb-3">
                                <label class="form-label">Tình Trạng</label>
                                <asp:DropDownList ID="DropDownList3" runat="server" CssClass="form-select">
                                    <asp:ListItem Value="1">Đang Chiếu</asp:ListItem>
                                    <asp:ListItem Value="0">Tạm Ẩn</asp:ListItem>
                                </asp:DropDownList>
                            </div>

                        </div>
                    </div>

                    <div class="modal-footer">
                        <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Đóng</button>
                        <asp:Button ID="btnCapNhat" runat="server" Text="Cập nhật" CssClass="btn btn-success" />
                    </div>
                </div>
            </div>
        </div>

        <!-- ================= MODAL DELETE ================= -->

        <div class="modal fade" id="deleteModal" tabindex="-1">
            <div class="modal-dialog">
                <div class="modal-content">
                    <div class="modal-header">
                        <h5 class="modal-title">Xóa Suất Chiếu</h5>
                        <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
                    </div>

                    <div class="modal-body">
                        <div class="alert alert-danger">Bạn có chắc chắn muốn xóa suất chiếu <strong>Truy tìm long diên hương</strong> vào ngày <strong>17-5-2026</strong>?</div>
                    </div>

                    <div class="modal-footer">
                        <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Đóng</button>
                        <asp:Button ID="btnXoa" runat="server" Text="Xác nhận" CssClass="btn btn-danger" />
                    </div>
                </div>
            </div>
        </div>

        <!-- ================= MODAL Tạo Vé ================= -->
        <div class="modal fade" id="chiTietModal" tabindex="-1">
            <div class="modal-dialog modal-xl">
                <div class="modal-content">
                    <div class="modal-header">
                        <h5 class="modal-title">Tạo Vé Cho Suất Chiếu</h5>
                        <button type="button" class="btn-close" ata-bs-dismiss="modal"></button>
                    </div>

                    <div class="modal-body">
                        <div class="row">
                            <div class="alert alert-warning" role="alert">
                        Bạn có chắc chắn muốn tạo vé cho phim
                        <strong>truy tìm long diên hương</strong> vào ngày <strong>25-5-2026</strong>?
                    </div>
                        </div>

                    </div>

                    <div class="modal-footer">
                        <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Đóng</button>
                        <asp:Button ID="btnTaoVe" runat="server" Text="Xác nhận" CssClass="btn btn-warning" />
                    </div>
                </div>
            </div>
        </div>

    </div>
</asp:Content>
