<%@ Page Language="C#" MasterPageFile="~/Admin/Admin.Master" AutoEventWireup="true" CodeBehind="Phim.aspx.cs" Inherits="DoAn.Admin.Phim" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

    <div class="container">
        <div class="row">
            <div class="col-lg-12">
                <div class="card radius-10 border-top border-0 border-3 border-info">
                    <!-- Header -->
                    <div class="card-header d-flex justify-content-between">
                        <h4 class="mt-2"><b>DANH SÁCH PHIM</b></h4>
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
                                        <th class="text-center">Hình Ảnh</th>
                                        <th class="text-center">Đạo Diễn</th>
                                        <th class="text-center">Ngày Phát Hành</th>
                                        <th class="text-center">Quốc Gia</th>
                                        <th class="text-center">Trạng Thái</th>
                                        <th class="text-center">Action</th>
                                    </tr>
                                </thead>
                                <tbody>

                                    <!-- PHIM 1 -->
                                    <tr>
                                        <th class="align-middle text-center">1</th>
                                        <td class="align-middle text-wrap">Địa Đạo: Mặt Trời Trong Bóng Tối</td>
                                        <td class="align-middle">
                                            <img src="https://riocinemas.vn/Areas/Admin/Content/Fileuploads/images/poster%20web/2025/T4/SCDB.jpg"
                                                class="img-fluid" style="width: 100px; height: 100px; object-fit: cover;" />
                                        </td>

                                        <td class="align-middle">Bùi Thạc Chuyên</td>
                                        <td class="align-middle text-center">2025-04-04</td>
                                        <td class="align-middle text-center">Việt Nam</td>

                                        <td class="align-middle text-center text-nowrap" style="width: 140px;">
                                            <button type="button" class="btn btn-success w-100 text-light">Đang Chiếu</button>
                                        </td>

                                        <td class="align-middle text-center text-nowrap" style="width: 220px;">
                                            <button type="button" class="btn btn-secondary me-2" data-bs-toggle="modal" data-bs-target="#chiTietModal">
                                                Chi Tiết</button>

                                            <button type="button" class="btn btn-info text-light me-2"
                                                data-bs-toggle="modal" data-bs-target="#updateModal">
                                                Cập nhật</button>

                                            <button type="button" class="btn btn-danger" data-bs-toggle="modal" data-bs-target="#deleteModal">Xóa </button>
                                        </td>
                                    </tr>

                                    <!-- PHIM 2 -->
                                    <tr>
                                        <th class="align-middle text-center">2</th>
                                        <td class="align-middle text-wrap">Lật Mặt 8: Vòng Tay Nắng</td>

                                        <td class="align-middle">
                                            <img src="https://image-worker.momocdn.net/img/77210013985876184-lm81.png?size=M&referer=cinema.momocdn.net"
                                                class="img-fluid" style="width: 100px; height: 100px; object-fit: cover;" />
                                        </td>

                                        <td class="align-middle">Lý Hải</td>
                                        <td class="align-middle text-center">2025-04-25 </td>

                                        <td class="align-middle text-center">Việt Nam </td>

                                        <td class="align-middle text-center text-nowrap">
                                            <button class="btn btn-success w-100 text-light">Chưa Chiếu </button>
                                        </td>

                                        <td class="align-middle text-center text-nowrap">
                                            <button class="btn btn-secondary me-2" data-bs-toggle="modal"
                                                data-bs-target="#chiTietModal">
                                                Chi Tiết</button>

                                            <button class="btn btn-info text-light me-2" data-bs-toggle="modal"
                                                data-bs-target="#updateModal">
                                                Cập nhật</button>
                                            <button class="btn btn-danger" data-bs-toggle="modal" data-bs-target="#deleteModal">Xóa</button>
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
                        <h5 class="modal-title">Thêm Phim Mới</h5>

                        <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
                    </div>

                    <div class="modal-body">
                        <div class="row">
                            <div class="col-md-6 mb-3">
                                <label class="form-label">Tên Phim</label>

                                <asp:TextBox ID="txtTenPhim" runat="server"
                                    CssClass="form-control"></asp:TextBox>
                            </div>

                            <div class="col-md-6 mb-3">
                                <label class="form-label">Hình Ảnh</label>

                                <asp:TextBox ID="txtHinhAnh" runat="server"
                                    CssClass="form-control"></asp:TextBox>
                            </div>

                            <div class="col-md-4 mb-3">
                                <label class="form-label">Đạo Diễn</label>

                                <asp:TextBox ID="txtDaoDien" runat="server"
                                    CssClass="form-control"></asp:TextBox>
                            </div>

                            <div class="col-md-4 mb-3">
                                <label class="form-label">Quốc Gia</label>

                                <asp:TextBox ID="txtQuocGia" runat="server"
                                    CssClass="form-control"></asp:TextBox>
                            </div>

                            <div class="col-md-4 mb-3">
                                <label class="form-label">Ngày Phát Hành</label>
                                <asp:TextBox ID="txtNgayPhatHanh" runat="server"
                                    TextMode="Date" CssClass="form-control"></asp:TextBox>
                            </div>

                            <div class="col-md-6 mb-3">
                                <label class="form-label">Thể Loại</label>
                                <asp:TextBox ID="txtTheLoai" runat="server"
                                    CssClass="form-control"></asp:TextBox>
                            </div>

                            <div class="col-md-3 mb-3">
                                <label class="form-label">Thời Lượng</label>
                                <asp:TextBox ID="txtThoiLuong" runat="server"
                                    TextMode="Number" CssClass="form-control"></asp:TextBox>
                            </div>

                            <div class="col-md-3 mb-3">
                                <label class="form-label">Trạng Thái</label>
                                <asp:DropDownList ID="ddlTrangThai" runat="server" CssClass="form-select">
                                    <asp:ListItem Text="Ngừng Chiếu" Value="0"></asp:ListItem>
                                    <asp:ListItem Text="Sắp Chiếu" Value="1"></asp:ListItem>
                                    <asp:ListItem Text="Đang Chiếu" Value="2"></asp:ListItem>
                                </asp:DropDownList>
                            </div>

                            <div class="col-md-12 mb-3">
                                <label class="form-label">Mô Tả</label>
                                <asp:TextBox ID="txtMoTa" runat="server" CssClass="form-control" TextMode="MultiLine" Rows="4"></asp:TextBox>
                            </div>

                            <div class="col-md-12 mb-3">
                                <label class="form-label">Trailer</label>
                                <asp:TextBox ID="txtTrailer" runat="server" CssClass="form-control"></asp:TextBox>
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
                        <h5 class="modal-title">Cập Nhật Thông Tin Phim</h5>
                        <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
                    </div>

                    <div class="modal-body">
                        <div class="row">
                            <div class="col-md-6 mb-3">
                                <label class="form-label">Tên Phim</label>
                                <asp:TextBox ID="txtphim" runat="server" CssClass="form-control"></asp:TextBox>
                            </div>

                            <div class="col-md-6 mb-3">
                                <label class="form-label">Hình Ảnh</label>
                                <asp:TextBox ID="TextBox2" runat="server" CssClass="form-control"></asp:TextBox>
                            </div>

                            <div class="col-md-3 mb-3">
                                <label class="form-label">Đạo Diễn</label>
                                <asp:TextBox ID="TextBox3" runat="server" CssClass="form-control"></asp:TextBox>
                            </div>

                            <div class="col-md-5 mb-3">
                                <label class="form-label">Diễn Viên</label>
                                <asp:TextBox ID="txtDienVien" runat="server" CssClass="form-control"></asp:TextBox>
                            </div>

                            <div class="col-md-4 mb-3">
                                <label class="form-label">Nhà Sản Xuất</label>
                                <asp:TextBox ID="txtNhaSanXuat" runat="server" CssClass="form-control"></asp:TextBox>
                            </div>

                            <div class="col-md-4 mb-3">
                                <label class="form-label">Quốc Gia</label>
                                <asp:TextBox ID="TextBox4" runat="server" CssClass="form-control"></asp:TextBox>
                            </div>

                            <div class="col-md-4 mb-3">
                                <label class="form-label">Ngôn Ngữ</label>
                                <asp:TextBox ID="txtNgonNgu" runat="server" CssClass="form-control"></asp:TextBox>
                            </div>

                            <div class="col-md-4 mb-3">
                                <label class="form-label">Ngày Phát Hành</label>
                                <asp:TextBox ID="TextBox5" runat="server" TextMode="Date" CssClass="form-control"> </asp:TextBox>
                            </div>

                            <div class="col-md-6 mb-3">
                                <label class="form-label">Thể Loại</label>
                                <asp:TextBox ID="TextBox6" runat="server" CssClass="form-control"></asp:TextBox>
                            </div>

                            <div class="col-md-3 mb-3">
                                <label class="form-label">Thời Lượng</label>
                                <asp:TextBox ID="TextBox7" runat="server" TextMode="Number" CssClass="form-control"> </asp:TextBox>
                            </div>

                            <div class="col-md-3 mb-3">
                                <label class="form-label">Trạng Thái</label>
                                <asp:DropDownList ID="DropDownList1" runat="server" CssClass="form-select">
                                    <asp:ListItem Text="Ngừng Chiếu" Value="0"></asp:ListItem>
                                    <asp:ListItem Text="Sắp Chiếu" Value="1"></asp:ListItem>
                                    <asp:ListItem Text="Đang Chiếu" Value="2"></asp:ListItem>
                                </asp:DropDownList>
                            </div>

                            <div class="col-md-12 mb-3">
                                <label class="form-label">Mô Tả</label>
                                <asp:TextBox ID="TextBox8" runat="server" TextMode="MultiLine" Rows="3" CssClass="form-control"></asp:TextBox>
                            </div>

                            <div class="col-md-12 mb-3">
                                <label class="form-label">Trailer</label>
                                <asp:TextBox ID="TextBox9" runat="server" CssClass="form-control"></asp:TextBox>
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
                        <h5 class="modal-title">Xóa Phim</h5>
                        <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
                    </div>

                    <div class="modal-body">
                        <div class="alert alert-danger">Bạn có chắc chắn muốn xóa phim này?</div>
                    </div>

                    <div class="modal-footer">
                        <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Đóng</button>
                        <asp:Button ID="btnXoa" runat="server" Text="Xác nhận" CssClass="btn btn-danger" />
                    </div>
                </div>
            </div>
        </div>

        <!-- ================= MODAL CHI TIẾT ================= -->

        <div class="modal fade" id="chiTietModal" tabindex="-1">
            <div class="modal-dialog modal-xl">
                <div class="modal-content">
                    <div class="modal-header">
                        <h5 class="modal-title">Chi Tiết Phim</h5>
                        <button type="button" class="btn-close" ata-bs-dismiss="modal"></button>
                    </div>

                    <div class="modal-body">
                        <div class="row">
                            <div class="col-lg-12">
                                <div class="ratio ratio-16x9 shadow-lg overflow-hidden" style="height: 400px;">
                                    <iframe src="https://www.youtube.com/embed/xh6IDHjvytU" allowfullscreen></iframe>
                                </div>
                            </div>
                        </div>

                        <div class="row mt-3">
                            <div class="col-lg-4 text-center shadow-lg rounded">
                                <img src="https://riocinemas.vn/Areas/Admin/Content/Fileuploads/images/poster%20web/2025/T4/SCDB.jpg"
                                    class="img-fluid rounded mt-3" style="max-height: 300px;" />
                            </div>

                            <div class="col-lg-8">
                                <table class="table table-bordered">
                                    <tbody>
                                        <tr>
                                            <th style="width: 35%;">Tên Phim</th>
                                            <td>Địa Đạo: Mặt Trời Trong Bóng Tối</td>
                                        </tr>

                                        <tr>
                                            <th>Đạo Diễn</th>
                                            <td>Bùi Thạc Chuyên</td>
                                        </tr>

                                        <tr>
                                            <th>Thể Loại</th>
                                            <td>Lịch sử, Chiến tranh</td>
                                        </tr>

                                        <tr>
                                            <th>Thời Lượng</th>
                                            <td>128 phút</td>
                                        </tr>
                                    </tbody>
                                </table>
                            </div>

                            <div class="col-lg-12 shadow-lg rounded mt-3">
                                <h5 class="mt-2">Nội dung phim</h5>
                                <p>Địa Đạo: Mặt Trời Trong Bóng Tối là dự án điện ảnh kỷ niệm 50 năm hòa bình thống nhất đất nước... </p>
                            </div>
                        </div>
                    </div>

                    <div class="modal-footer">
                        <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Đóng</button>
                    </div>
                </div>
            </div>
        </div>

    </div>
</asp:Content>
