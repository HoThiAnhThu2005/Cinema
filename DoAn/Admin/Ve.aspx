<%@ Page Language="C#" MasterPageFile="~/Admin/Admin.Master" AutoEventWireup="true" CodeBehind="Ve.aspx.cs" Inherits="DoAn.Admin.Ve" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <div class="card radius-10 border-top border-0 border-3 border-primary shadow-sm">
        <div class="card-header d-flex justify-content-between align-items-center">
            <h4 class="card-title my-1">DANH SÁCH VÉ</h4>
        </div>

        <div class="card-body">
            <div class="table-responsive">
                <table class="table table-bordered table-hover align-middle">
                    <thead class="table-primary text-center">
                        <tr>
                            <th>#</th>
                            <th>Mã Vé</th>
                            <th>Khách Hàng</th>
                            <th>Tên Phim</th>
                            <th>Suất Chiếu</th>
                            <th>Giá Vé</th>
                            <th>Ngày Đặt</th>
                            <th>Trạng Thái</th>
                            <th>Action</th>
                        </tr>
                    </thead>

                    <tbody>
                        <!-- DÒNG 1 -->
                        <tr>
                            <td class="text-center">1</td>
                            <td>VE001</td>
                            <td>Nguyễn Văn A</td>
                            <td>Avengers: Endgame</td>
                            <td>19:30 - 20/05/2026</td>
                            <td>120.000 ₫</td>
                            <td>20/05/2026</td>
                            <td class="text-center">
                                <span class="badge bg-success">Đã thanh toán</span>
                            </td>

                            <td class="text-center text-nowrap">
                                <button type="button" class="btn btn-sm btn-info text-light" data-bs-toggle="modal"
                                    data-bs-target="#capNhatModal">
                                    Cập Nhật</button>

                                <button type="button" class="btn btn-sm btn-danger ms-2">Xóa</button>
                            </td>
                        </tr>

                        <!-- DÒNG 2 -->
                        <tr>
                            <td class="text-center">2</td>
                            <td>VE002</td>
                            <td>Trần Thị B</td>
                            <td>Spider-Man: No Way Home</td>
                            <td>21:00 - 21/05/2026</td>
                            <td>150.000 ₫</td>
                            <td>21/05/2026</td>
                            <td class="text-center">
                                <span class="badge bg-warning text-dark">Chưa thanh toán</span>
                            </td>

                            <td class="text-center text-nowrap">
                                <button type="button" class="btn btn-sm btn-info text-light"
                                    data-bs-toggle="modal" data-bs-target="#capNhatModal">
                                    Cập Nhật</button>
                                <button type="button" class="btn btn-sm btn-danger ms-2">Xóa </button>
                            </td>
                        </tr>

                        <!-- DÒNG 3 -->
                        <tr>
                            <td class="text-center">3</td>
                            <td>VE003</td>
                            <td>Lê Văn C</td>
                            <td>Doctor Strange 2</td>
                            <td>18:00 - 22/05/2026</td>
                            <td>100.000 ₫</td>
                            <td>22/05/2026</td>
                            <td class="text-center">
                                <span class="badge bg-danger">Đã hủy</span>
                            </td>

                            <td class="text-center text-nowrap">
                                <button type="button" class="btn btn-sm btn-info text-light"
                                    data-bs-toggle="modal" data-bs-target="#capNhatModal">
                                    Cập Nhật</button>
                                <button type="button" class="btn btn-sm btn-danger ms-2">Xóa</button>
                            </td>
                        </tr>
                    </tbody>
                </table>
            </div>
        </div>
    </div>

    <!-- MODAL CẬP NHẬT -->
    <div class="modal fade" id="capNhatModal" tabindex="-1" aria-hidden="true">
        <div class="modal-dialog modal-lg">
            <div class="modal-content">
                <div class="modal-header bg-primary text-white">
                    <h5 class="modal-title">CẬP NHẬT VÉ</h5>
                    <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal"></button>
                </div>

                <div class="modal-body">
                    <div class="row">
                        <!-- KHÁCH HÀNG -->
                        <div class="col-lg-6 mb-3">
                            <label class="form-label">Khách Hàng</label>
                            <asp:TextBox ID="txtKhachHang" runat="server" CssClass="form-control"> </asp:TextBox>
                        </div>

                        <!-- SUẤT CHIẾU -->
                        <div class="col-lg-6 mb-3">
                            <label class="form-label">Suất Chiếu </label>
                            <asp:TextBox ID="txtSuatChieu" runat="server" CssClass="form-control"></asp:TextBox>
                        </div>

                        <!-- GHẾ -->
                        <div class="col-lg-6 mb-3">
                            <label class="form-label">Ghế</label>
                            <asp:TextBox ID="txtGhe" runat="server" CssClass="form-control"></asp:TextBox>
                        </div>

                        <!-- GIÁ VÉ -->
                        <div class="col-lg-6 mb-3">
                            <label class="form-label">Giá Vé</label>
                            <asp:TextBox ID="txtGiaVe" runat="server" CssClass="form-control"> </asp:TextBox>
                        </div>

                        <!-- NGÀY ĐẶT -->
                        <div class="col-lg-6 mb-3">
                            <label class="form-label">Ngày Đặt</label>
                            <asp:TextBox ID="txtNgayDat" runat="server" CssClass="form-control" TextMode="Date"></asp:TextBox>
                        </div>

                        <!-- TRẠNG THÁI -->
                        <div class="col-lg-6 mb-3">
                            <label class="form-label">Trạng Thái</label>
                            <asp:DropDownList ID="ddlTrangThai" runat="server" CssClass="form-select">
                                <asp:ListItem Text="Chưa thanh toán" Value="0"></asp:ListItem>
                                <asp:ListItem Text="Đã thanh toán" Value="1"></asp:ListItem>
                                <asp:ListItem Text="Đã hủy" Value="2"></asp:ListItem>
                            </asp:DropDownList>
                        </div>
                    </div>
                </div>

                <div class="modal-footer">
                    <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Đóng </button>
                    <asp:Button ID="btnCapNhat" runat="server"
                        Text="Lưu Cập Nhật" CssClass="btn btn-primary" />
                </div>
            </div>
        </div>
    </div>
</asp:Content>
