<%@ Page Language="C#" MasterPageFile="~/Admin/Admin.Master" AutoEventWireup="true" CodeBehind="Ghe.aspx.cs" Inherits="DoAn.Admin.Ghế" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <div class="container">
        <div class="row">
            <div class="col-lg-4">
                <div class="card radius-10 border-top border-0 border-3 border-info">
                    <div class="card-header">
                        <h4 class="my-1">THÊM GHẾ MỚI</h4>
                    </div>

                    <div class="card-body">
                        <div class="col-md-12 mb-2">
                            <label>Tên Ghế</label>
                            <asp:TextBox ID="txtTenGhe" runat="server" CssClass="form-control mt-1" placeholder="Nhập tên ghế"></asp:TextBox>
                        </div>

                        <div class="col-md-12 mb-2">
                            <label>Giá Ghế</label>
                            <asp:TextBox ID="txtGiaGhe" runat="server" CssClass="form-control mt-1" placeholder="Nhập giá ghế"></asp:TextBox>
                        </div>

                        <div class="col-md-12 mb-2">
                            <label>Phòng Chiếu</label>
                            <asp:DropDownList ID="ddlPhongChieu" runat="server" CssClass="form-select mt-1">
                                <asp:ListItem Text="Chọn Phòng Chiếu" Value=""></asp:ListItem>
                                <asp:ListItem Text="Phòng 1" Value="1"></asp:ListItem>
                                <asp:ListItem Text="Phòng 2" Value="2"></asp:ListItem>
                                <asp:ListItem Text="Phòng 3" Value="3"></asp:ListItem>
                                <asp:ListItem Text="Phòng 4" Value="4"></asp:ListItem>
                                <asp:ListItem Text="Phòng 5" Value="5"></asp:ListItem>
                            </asp:DropDownList>
                        </div>

                        <div class="col-md-12 mb-2">
                            <label>Tình Trạng</label>
                            <asp:DropDownList ID="ddlTinhTrang" runat="server" CssClass="form-select mt-1">
                                <asp:ListItem Text="Hoạt Động" Value="1"></asp:ListItem>
                                <asp:ListItem Text="Tạm Dừng" Value="0"></asp:ListItem>
                            </asp:DropDownList>
                        </div>
                    </div>
                    <div class="card-footer text-end">
                        <asp:Button ID="btnThem" runat="server" Text="Thêm ghế" CssClass="btn btn-primary" />
                    </div>
                </div>
            </div>

            <div class="col-lg-8">
                <div class="card radius-10 border-top border-0 border-3 border-info">
                    <div class="card-header d-flex justify-content-between">
                        <h4 class="my-1">DANH SÁCH GHẾ</h4>
                    </div>
                        <div class="table-responsive">
                            <table class="table table-bordered table-hover">
                                <thead>
                                    <tr class="bg-primary text-light text-nowrap">
                                        <th class="text-center">#</th>
                                        <th class="text-center">Tên Ghế</th>
                                        <th class="text-center">Giá Ghế</th>
                                        <th class="text-center">Phòng Chiếu</th>
                                        <th class="text-center">Tình Trạng</th>
                                        <th class="text-center">Action</th>
                                    </tr>
                                </thead>

                                <tbody>
                                    <tr class="text-nowrap">
                                        <th class="align-middle text-center" style="width: 30px;">1</th>
                                        <td class="align-middle text-center">A1</td>
                                        <td class="align-middle text-center">900.000đ</td>
                                        <td class="align-middle">Phòng 1</td>
                                        <td class="align-middle text-center" style="width: 150px;">
                                            <button class="btn btn-success w-100 text-light">Hoạt Động</button>
                                        </td>

                                        <td class="align-middle text-center" style="width: 150px;">
                                            <button type="button" class="btn btn-info text-light me-2" data-bs-toggle="modal" data-bs-target="#updateModal">Cập nhật</button>
                                            <button class="btn btn-danger" data-bs-toggle="modal" data-bs-target="#deleteModal">Xóa</button>
                                        </td>
                                    </tr>

                                    <tr class="text-nowrap">
                                        <th class="align-middle text-center">2</th>
                                        <td class="align-middle text-center">A2</td>
                                        <td class="align-middle text-center">750.000đ</td>
                                        <td class="align-middle">Phòng 2</td>
                                        <td class="align-middle text-center">
                                            <button class="btn btn-secondary w-100 text-light">Tạm Dừng</button>
                                        </td>

                                        <td class="align-middle text-center">
                                            <button class="btn btn-info text-light me-2" data-bs-toggle="modal" data-bs-target="#updateModal">Cập Nhật</button>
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
    </div>

    <!-- Modal Cập Nhật -->
    <div class="modal fade" id="updateModal" tabindex="-1" aria-hidden="true">
        <div class="modal-dialog">
            <div class="modal-content">
                <div class="modal-header">
                    <h5 class="modal-title">Cập Nhật Ghế</h5>
                    <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
                </div>

                <div class="modal-body">
                    <div class="col-md-12 mb-2">
                        <label>Tên Ghế</label>
                        <asp:TextBox ID="txtUpdateTenGhe" runat="server" CssClass="form-control mt-1"></asp:TextBox>
                    </div>

                    <div class="col-md-12 mb-2">
                        <label>Giá Ghế</label>
                        <asp:TextBox ID="txtUpdateGiaGhe" runat="server" CssClass="form-control mt-1"></asp:TextBox>
                    </div>

                    <div class="col-md-12 mb-2">
                        <label>Phòng Chiếu</label>
                        <asp:DropDownList ID="ddlUpdatePhong" runat="server" CssClass="form-select mt-1">
                            <asp:ListItem Text="Phòng 1" Value="1"></asp:ListItem>
                            <asp:ListItem Text="Phòng 2" Value="2"></asp:ListItem>
                            <asp:ListItem Text="Phòng 3" Value="3"></asp:ListItem>
                            <asp:ListItem Text="Phòng 4" Value="4"></asp:ListItem>
                        </asp:DropDownList>
                    </div>

                    <div class="col-md-12 mb-2">
                        <label>Tình Trạng</label>
                        <asp:DropDownList ID="ddlUpdateTinhTrang" runat="server" CssClass="form-select mt-1">
                            <asp:ListItem Text="Hoạt Động" Value="1"></asp:ListItem>
                            <asp:ListItem Text="Tạm Dừng" Value="0"></asp:ListItem>
                        </asp:DropDownList>
                    </div>
                </div>

                <div class="modal-footer">
                    <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Đóng</button>
                    <asp:Button ID="btnUpdate" runat="server" Text="Cập nhật" CssClass="btn btn-primary" />
                </div>
            </div>
        </div>
    </div>

    <!-- Modal Xóa -->
    <div class="modal fade" id="deleteModal" tabindex="-1" aria-hidden="true">
        <div class="modal-dialog">
            <div class="modal-content">
                <div class="modal-header">
                    <h5 class="modal-title">Xóa Ghế</h5>
                    <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
                </div>

                <div class="modal-body">
                    <div class="alert alert-danger">
                        Bạn có chắc chắn muốn xóa ghế <strong>A1</strong> không?
                    </div>
                </div>

                <div class="modal-footer">
                    <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Đóng</button>
                    <asp:Button ID="btnDelete" runat="server" Text="Xác nhận" CssClass="btn btn-danger" />
                </div>
            </div>
        </div>
    </div>
</asp:Content>
