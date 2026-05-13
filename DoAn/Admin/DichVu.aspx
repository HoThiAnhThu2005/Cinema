<%@ Page Language="C#" MasterPageFile="~/Admin/Admin.Master" AutoEventWireup="true" CodeBehind="DichVu.aspx.cs" Inherits="DoAn.Admin.DichVu" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <div class="container-fluid mt-3">
        <div class="row">
            <!-- FORM THÊM -->
            <div class="col-lg-3">
                <div class="card radius-10 border-top border-0 border-3 border-info shadow-sm">
                    <div class="card-header">
                        <h4 class="card-title my-1">THÊM DỊCH VỤ</h4>
                    </div>

                    <div class="card-body">
                        <div class="mb-3">
                            <label class="mb-1">Tên dịch vụ</label>
                            <asp:TextBox ID="txtTenDichVu" runat="server"
                                CssClass="form-control" placeholder="Nhập tên dịch vụ">
                            </asp:TextBox>
                        </div>

                        <div class="mb-3">
                            <label class="mb-1">Hình ảnh</label>
                            <asp:TextBox ID="txtHinhAnh" runat="server"
                                CssClass="form-control" placeholder="Nhập link hình ảnh">
                            </asp:TextBox>
                        </div>

                        <div class="mb-3">
                            <label class="mb-1">Giá dịch vụ</label>
                            <asp:TextBox ID="txtGiaDichVu" runat="server"
                                CssClass="form-control" placeholder="Nhập giá dịch vụ">
                            </asp:TextBox>
                        </div>

                        <div class="mb-3">
                            <label class="mb-1">Mô tả dịch vụ</label>
                            <asp:TextBox ID="txtMoTa" runat="server" CssClass="form-control"
                                TextMode="MultiLine" Rows="3" placeholder="Nhập mô tả dịch vụ">
                            </asp:TextBox>
                        </div>

                        <div class="mb-3">
                            <label class="mb-1">Tình trạng</label>
                            <asp:DropDownList ID="ddlTinhTrang" runat="server" CssClass="form-select">
                                <asp:ListItem Text="Hiển thị" Value="1"></asp:ListItem>
                                <asp:ListItem Text="Tạm tắt" Value="0"></asp:ListItem>
                            </asp:DropDownList>
                        </div>
                    </div>

                    <div class="card-footer d-flex justify-content-end">
                        <asp:Button ID="btnThemMoi" runat="server"
                            Text="Thêm Mới" CssClass="btn btn-sm btn-primary" />
                    </div>
                </div>
            </div>

            <!-- DANH SÁCH -->
            <div class="col-lg-9">
                <div class="card radius-10 border-top border-0 border-3 border-info shadow-sm">
                    <div class="card-header">
                        <h4 class="card-title my-1">DANH SÁCH DỊCH VỤ</h4>
                    </div>

                    <div class="card-body">
                        <!-- TABLE -->
                        <div class="table-responsive">
                            <table class="table table-bordered table-hover">
                                <thead class="text-center align-middle">
                                    <tr class="table-primary">
                                        <th>#</th>
                                        <th class="text-nowrap">Tên dịch vụ</th>
                                        <th>Hình ảnh</th>
                                        <th>Giá dịch vụ</th>
                                        <th>Mô tả dịch vụ</th>
                                        <th>Tình trạng</th>
                                        <th>Action</th>
                                    </tr>
                                </thead>
                                <tbody>

                                    <!-- DÒNG 1 -->
                                    <tr>
                                        <td class="align-middle text-center">1</td>
                                        <td class="align-middle">Bắp Rang Bơ</td>

                                        <td class="align-middle text-center">
                                            <img src="https://afamilycdn.com/Images/Uploaded/Share/2010/06/07/baprrang.jpg"
                                                class="img-fluid rounded"
                                                style="width: 120px; height: 80px; object-fit: cover;" />
                                        </td>

                                        <td class="align-middle">45.000 ₫</td>
                                        <td class="align-middle text-wrap">Bắp rang bơ nóng hổi, giòn rụm, thơm lừng hương bơ.</td>

                                        <td class="align-middle text-center">
                                            <button class="btn btn-sm btn-success" type="button">
                                                <i class="fa-solid fa-square-check"></i>
                                                Hiển thị</button>
                                        </td>

                                        <td class="align-middle text-center text-nowrap">
                                            <button type="button" class="btn btn-sm btn-info text-light" data-bs-toggle="modal"
                                                data-bs-target="#capNhatModal">Cập Nhật</button>

                                            <button type="button" class="ms-2 btn btn-sm btn-danger"
                                                data-bs-toggle="modal" data-bs-target="#xoaModal"> Xóa </button>
                                        </td>
                                    </tr>

                                    <!-- DÒNG 2 -->
                                    <tr>
                                        <td class="align-middle text-center">2</td>
                                        <td class="align-middle">Coca Cola</td>
                                        <td class="align-middle text-center">
                                            <img src="https://iguov8nhvyobj.vcdn.cloud/media/wysiwyg/2020/072020/KICHI_VOUCHER_350x495.jpg"
                                                class="img-fluid rounded" style="width: 120px; height: 80px; object-fit: cover;" />
                                        </td>

                                        <td class="align-middle">20.000 ₫</td>

                                        <td class="align-middle text-wrap">Nước ngọt Coca Cola mát lạnh.</td>

                                        <td class="align-middle text-center">
                                            <button class="btn btn-sm btn-success" type="button">
                                                <i class="fa-solid fa-square-check"></i>
                                                Hiển thị </button>
                                        </td>

                                        <td class="align-middle text-center text-nowrap">
                                            <button type="button" class="btn btn-sm btn-info text-light" data-bs-toggle="modal"
                                                data-bs-target="#capNhatModal">Cập Nhật</button>
                                            <button type="button" class="ms-2 btn btn-sm btn-danger"  data-bs-toggle="modal" 
                                                data-bs-target="#xoaModal"> Xóa </button>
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

    <!-- MODAL CẬP NHẬT -->
    <div class="modal fade" id="capNhatModal" tabindex="-1" aria-hidden="true">
        <div class="modal-dialog">
            <div class="modal-content">
                <div class="modal-header">
                    <h5 class="modal-title">Cập nhật dịch vụ</h5>
                    <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
                </div>

                <div class="modal-body">
                    <div class="mb-2">
                        <label>Tên dịch vụ</label>
                        <asp:TextBox ID="txtUpdateTen" runat="server" CssClass="form-control"></asp:TextBox>
                    </div>

                    <div class="mb-2">
                        <label>Hình ảnh</label>
                        <asp:TextBox ID="txtUpdateHinh" runat="server"  CssClass="form-control"></asp:TextBox>
                    </div>

                    <div class="mb-2">
                        <label>Giá dịch vụ</label>
                        <asp:TextBox ID="txtUpdateGia" runat="server" CssClass="form-control"></asp:TextBox>
                    </div>
                </div>

                <div class="modal-footer">
                    <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Hủy</button>
                    <asp:Button ID="btnCapNhat" runat="server" Text="Cập nhật" CssClass="btn btn-primary" />
                </div>
            </div>
        </div>
    </div>

    <!-- MODAL XÓA -->
    <div class="modal fade" id="xoaModal" tabindex="-1" aria-hidden="true">
        <div class="modal-dialog">
            <div class="modal-content">
                <div class="modal-header">
                    <h5 class="modal-title">Xóa dịch vụ</h5>
                    <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
                </div>

                <div class="modal-body">
                    <div class="alert alert-danger">
                        <h6>Bạn có chắc chắn muốn xóa dịch vụ này không?</h6>
                        <b>Điều này không thể hoàn tác!</b>
                    </div>
                </div>

                <div class="modal-footer">
                    <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Hủy</button>
                    <asp:Button ID="btnXoa" runat="server" Text="Xóa" CssClass="btn btn-danger"/>
                </div>
            </div>
        </div>
    </div>
</asp:Content>
