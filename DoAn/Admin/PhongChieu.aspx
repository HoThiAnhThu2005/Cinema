<%@ Page Language="C#" MasterPageFile="~/Admin/Admin.Master" AutoEventWireup="true" CodeBehind="PhongChieu.aspx.cs" Inherits="DoAn.Admin.PhongChieu" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <div class="container">
        <div class="row">
            <div class="col-lg-12">

                <div class="card radius-10 border-top border-0 border-3 border-info">

                    <!-- HEADER -->
                    <div class="card-header d-flex justify-content-between">
                        <h4 class="mt-2">
                            <b>DANH SÁCH PHÒNG CHIẾU</b>
                        </h4>

                        <!-- BUTTON MỞ MODAL -->
                        <button type="button"
                            class="btn btn-primary"
                            data-bs-toggle="modal"
                            data-bs-target="#themModal">
                            Thêm phòng chiếu
                       
                        </button>
                    </div>

                    <!-- BODY -->
                    <div class="card-body table-responsive">

                        <table class="table table-bordered table-hover">

                            <thead>
                                <tr class="bg-primary text-light text-nowrap">
                                    <th class="text-center">#</th>
                                    <th class="text-center">Tên Phòng Chiếu</th>
                                    <th class="text-center">Hàng Dọc</th>
                                    <th class="text-center">Hàng Ngang</th>
                                    <th class="text-center">Trạng Thái</th>
                                    <th class="text-center">Action</th>
                                </tr>
                            </thead>

                            <tbody>

                                <tr>
                                    <th class="align-middle text-center">1</th>

                                    <td class="align-middle text-center">Phòng 1
                                    </td>

                                    <td class="align-middle text-center">10
                                    </td>

                                    <td class="align-middle text-center">8
                                    </td>

                                    <td class="align-middle text-center">
                                        <button type="button"
                                            class="btn btn-success w-100">
                                            Hoạt động
                                       
                                        </button>
                                    </td>

                                    <td class="align-middle text-center text-nowrap">
                                         <button type="button" class="btn btn-warning  text me-2" data-bs-toggle="modal" data-bs-target="#taoGheModal">Tạo ghế Auto</button>
                                        <button type="button" class="btn btn-info text-light me-2" data-bs-toggle="modal" data-bs-target="#updateModal">Cập nhật</button>

                                        <button type="button" class="btn btn-danger" data-bs-toggle="modal" data-bs-target="#deleteModal"> Xóa</button>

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

    <div class="modal fade" id="themModal" tabindex="-1" aria-hidden="true">
        <div class="modal-dialog">
            <div class="modal-content">
                <!-- HEADER -->
                <div class="modal-header">
                    <h5 class="modal-title">Thêm mới phòng chiếu</h5>
                    <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
                </div>

                <!-- BODY -->
                <div class="modal-body">
                    <!-- TÊN PHÒNG -->
                    <div class="mb-3">
                        <label class="form-label">Tên phòng chiếu</label>
                        <asp:TextBox ID="txtTenPhong" runat="server" CssClass="form-control" placeholder="Nhập tên phòng chiếu"></asp:TextBox>

                    </div>

                    <!-- HÀNG DỌC -->
                    <div class="mb-3">
                        <label class="form-label">Hàng dọc</label>
                        <asp:TextBox ID="txtHangDoc" runat="server" CssClass="form-control" placeholder="Nhập số hàng dọc"></asp:TextBox>
                    </div>

                    <!-- HÀNG NGANG -->
                    <div class="mb-3">
                        <label class="form-label">Hàng ngang </label>
                        <asp:TextBox ID="txtHangNgang" runat="server" CssClass="form-control" placeholder="Nhập số hàng ngang"> </asp:TextBox>
                    </div>

                    <!-- TRẠNG THÁI -->
                    <div class="mb-3">
                        <label class="form-label">Trạng thái </label>
                        <asp:DropDownList ID="ddlTrangThai" runat="server" CssClass="form-select">
                            <asp:ListItem Value="">Chọn trạng thái </asp:ListItem>
                            <asp:ListItem Value="1">Hoạt động</asp:ListItem>
                            <asp:ListItem Value="0">Ngưng hoạt động </asp:ListItem>
                        </asp:DropDownList>
                    </div>

                </div>

                <!-- FOOTER -->
                <div class="modal-footer">
                    <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Hủy</button>
                    <asp:Button ID="btn_Luu" runat="server" Text="Thêm Mới" CssClass="btn btn-primary" />
                </div>
            </div>
        </div>
    </div>

    <!-- ================= MODAL UPDATE ================= -->

    <div class="modal fade" id="updateModal" tabindex="-1">
        <div class="modal-dialog">
            <div class="modal-content">
                <div class="modal-header">
                    <h5 class="modal-title">Cập nhật phòng chiếu </h5>
                    <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
                </div>

                <div class="modal-body">
                    <!-- TÊN PHÒNG -->
                    <div class="mb-3">
                        <label class="form-label">Tên phòng chiếu</label>
                        <asp:TextBox ID="TextBox1" runat="server" CssClass="form-control" placeholder="Nhập tên phòng chiếu"></asp:TextBox>

                    </div>

                    <!-- HÀNG DỌC -->
                    <div class="mb-3">
                        <label class="form-label">Hàng dọc</label>
                        <asp:TextBox ID="TextBox2" runat="server" CssClass="form-control" placeholder="Nhập số hàng dọc"></asp:TextBox>
                    </div>

                    <!-- HÀNG NGANG -->
                    <div class="mb-3">
                        <label class="form-label">Hàng ngang </label>
                        <asp:TextBox ID="TextBox3" runat="server" CssClass="form-control" placeholder="Nhập số hàng ngang"> </asp:TextBox>
                    </div>

                    <!-- TRẠNG THÁI -->
                    <div class="mb-3">
                        <label class="form-label">Trạng thái </label>
                        <asp:DropDownList ID="DropDownList1" runat="server" CssClass="form-select">
                            <asp:ListItem Value="">Chọn trạng thái </asp:ListItem>
                            <asp:ListItem Value="1">Hoạt động</asp:ListItem>
                            <asp:ListItem Value="0">Ngưng hoạt động </asp:ListItem>
                        </asp:DropDownList>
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

    <div class="modal fade"
        id="deleteModal"
        tabindex="-1">

        <div class="modal-dialog">

            <div class="modal-content">

                <div class="modal-header">

                    <h5 class="modal-title">Xóa phòng chiếu
                    </h5>

                    <button type="button"
                        class="btn-close"
                        data-bs-dismiss="modal">
                    </button>

                </div>

                <div class="modal-body">

                    <div class="alert alert-danger">
                        Bạn có chắc chắn muốn phòng <strong>1</strong> xóa không?

                   
                    </div>

                </div>

                <div class="modal-footer">

                    <button type="button"
                        class="btn btn-secondary"
                        data-bs-dismiss="modal">
                        Đóng
                   
                    </button>

                    <asp:Button ID="btnXoa"
                        runat="server"
                        Text="Xác nhận"
                        CssClass="btn btn-danger" />

                </div>

            </div>

        </div>

    </div>

    <!-- ================= MODAL Tạo ghế auto ================= -->
    <div class="modal fade" id="taoGheModal" tabindex="-1">
        <div class="modal-dialog modal-xl">
            <div class="modal-content">
                <div class="modal-header">
                    <h5 class="modal-title">Tạo Vé Cho Phòng Chiếu</h5>
                    <button type="button" class="btn-close" ata-bs-dismiss="modal"></button>
                </div>

                <div class="modal-body">
                    <div class="row">
                        <div class="alert alert-warning" role="alert">
                            Bạn có chắc chắn muốn tạo ghế cho phòng <strong>1</strong> ?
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
</asp:Content>
