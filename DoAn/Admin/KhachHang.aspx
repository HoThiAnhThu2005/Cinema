<%@ Page Language="C#" MasterPageFile="~/Admin/Admin.Master" AutoEventWireup="true" CodeBehind="KhachHang.aspx.cs" Inherits="DoAn.Admin.KhachHang" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

    <div class="container">
        <div class="row">
            <div class="col-lg-12">
                <div class="card radius-10 border-top border-0 border-3 border-info">
                    <div class="card-header d-flex justify-content-between">
                        <h4 class="mt-2"><b>DANH SÁCH KHÁCH HÀNG</b></h4>
                        <button type="button" class="btn btn-primary" data-bs-toggle="modal" data-bs-target="#addModal">Thêm Khách Hàng</button>
                    </div>

                    <div class="card-body table-responsive">
                        <div class="table-responsive">
                            <table class="table table-bordered table-hover">
                                <thead>
                                    <tr class="bg-primary text-light text-nowrap">
                                        <th class="text-center">#</th>
                                        <th class="text-center">Họ Và Tên</th>
                                        <th class="text-center">Email</th>
                                        <th class="text-center">Số Điện Thoại</th>
                                        <th class="text-center">Ngày Sinh</th>
                                        <th class="text-center">Kích Hoạt</th>
                                        <th class="text-center">Tình Trạng</th>
                                        <th class="text-center">Action</th>
                                    </tr>
                                </thead>

                                <tbody>
                                    <tr class="text-nowrap">
                                        <th class="align-middle text-center">1</th>
                                        <td class="align-middle">Nguyễn Văn An</td>
                                        <td class="align-middle">an.nguyen@gmail.com</td>
                                        <td class="align-middle text-center">0905123456</td>
                                        <td class="align-middle text-center">1999-05-10</td>
                                        <td class="align-middle text-center">
                                            <button class="btn btn-success w-100">Đã Kích Hoạt</button>
                                        </td>
                                        <td class="align-middle text-center">
                                            <button class="btn btn-info w-100 text-light">Hoạt Động</button>
                                        </td>
                                        <td class="align-middle text-center" style="width: 200px;">
                                            <button type="button" class="btn btn-success me-2" data-bs-toggle="modal" data-bs-target="#updateModal">Cập nhật</button>
                                            <button type="button" class="btn btn-danger" data-bs-toggle="modal" data-bs-target="#deleteModal">Xóa</button>
                                        </td>
                                    </tr>

                                    <tr class="text-nowrap">
                                        <th class="align-middle text-center">2</th>
                                        <td class="align-middle">Trần Thị Bình</td>
                                        <td class="align-middle">binh.tran@gmail.com</td>
                                        <td class="align-middle text-center">0912345678</td>
                                        <td class="align-middle text-center">2000-02-18</td>
                                        <td class="align-middle text-center">
                                            <button class="btn btn-secondary w-100">Chưa Kích Hoạt</button>
                                        </td>
                                        <td class="align-middle text-center">
                                            <button class="btn btn-warning w-100 text-dark">Tạm Khóa</button>
                                        </td>
                                        <td class="align-middle text-center" style="width: 200px;">
                                            <button class="btn btn-success me-2" data-bs-toggle="modal" data-bs-target="#updateModal">Cập nhật</button>
                                            <button class="btn btn-danger" data-bs-toggle="modal" data-bs-target="#deleteModal">Xóa</button>
                                        </td>
                                    </tr>

                                    <tr class="text-nowrap">
                                        <th class="align-middle text-center">3</th>
                                        <td class="align-middle">Lê Minh Cường</td>
                                        <td class="align-middle">cuong.le@gmail.com</td>
                                        <td class="align-middle text-center">0935666777</td>
                                        <td class="align-middle text-center">1998-11-20</td>
                                        <td class="align-middle text-center">
                                            <button class="btn btn-success w-100">Đã Kích Hoạt</button>
                                        </td>
                                        <td class="align-middle text-center">
                                            <button class="btn btn-info w-100 text-light">Hoạt Động</button>
                                        </td>
                                        <td class="align-middle text-center" style="width: 200px;">
                                            <button class="btn btn-success me-2" data-bs-toggle="modal" data-bs-target="#updateModal"> Cập nhật </button>
                                            <button class="btn btn-danger" data-bs-toggle="modal" data-bs-target="#deleteModal">Xóa</button>
                                        </td>
                                    </tr>

                                    <tr class="text-nowrap">
                                        <th class="align-middle text-center">4</th>
                                        <td class="align-middle">Phạm Hoàng Dũng</td>
                                        <td class="align-middle">dung.pham@gmail.com</td>
                                        <td class="align-middle text-center">0948888999</td>
                                        <td class="align-middle text-center">1997-08-12</td>
                                        <td class="align-middle text-center">
                                            <button class="btn btn-secondary w-100">Chưa Kích Hoạt</button>
                                        </td>
                                        <td class="align-middle text-center">
                                            <button class="btn btn-info w-100 text-light">Hoạt Động</button>
                                        </td>
                                        <td class="align-middle text-center" style="width: 200px;">
                                            <button class="btn btn-success me-2" data-bs-toggle="modal" data-bs-target="#updateModal">Cập nhật</button>
                                            <button class="btn btn-danger" data-bs-toggle="modal" data-bs-target="#deleteModal">Xóa</button>
                                        </td>
                                    </tr>

                                    <tr class="text-nowrap">
                                        <th class="align-middle text-center">5</th>
                                        <td class="align-middle">Ngô Thị Hà</td>
                                        <td class="align-middle">ha.ngo@gmail.com</td>
                                        <td class="align-middle text-center">0977111222</td>
                                        <td class="align-middle text-center">2001-01-15</td>
                                        <td class="align-middle text-center">
                                            <button class="btn btn-success w-100">Đã Kích Hoạt</button>
                                        </td>
                                        <td class="align-middle text-center">
                                            <button class="btn btn-info w-100 text-light">Hoạt Động</button>
                                        </td>
                                        <td class="align-middle text-center" style="width: 200px;">
                                            <button class="btn btn-success me-2" data-bs-toggle="modal" data-bs-target="#updateModal">Cập nhật</button>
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

    <!-- Modal Thêm -->
    <div class="modal fade" id="addModal" tabindex="-1">
        <div class="modal-dialog modal-lg">
            <div class="modal-content">
                <div class="modal-header">
                    <h5 class="modal-title">Thêm Khách Hàng</h5>
                    <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
                </div>

                <div class="modal-body">
                    <div class="row">
                        <div class="col-md-6 mb-3">
                            <label class="form-label">Họ Và Tên</label>
                            <input type="text" class="form-control" />
                        </div>

                        <div class="col-md-6 mb-3">
                            <label class="form-label">Email</label>
                            <input type="email" class="form-control" />
                        </div>

                        <div class="col-md-6 mb-3">
                            <label class="form-label">Mật Khẩu</label>
                            <input type="password" class="form-control" />
                        </div>

                        <div class="col-md-6 mb-3">
                            <label class="form-label">Số Điện Thoại</label>
                            <input type="text" class="form-control" />
                        </div>

                        <div class="col-md-6 mb-3">
                            <label class="form-label">Ngày Sinh</label>
                            <input type="date" class="form-control" />
                        </div>

                        <div class="col-md-6 mb-3">
                            <label class="form-label">CCCD</label>
                            <input type="text" class="form-control" />
                        </div>
                    </div>
                </div>

                <div class="modal-footer">
                    <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Đóng</button>
                    <button type="button" class="btn btn-primary" data-bs-dismiss="modal">Thêm mới</button>
                </div>
            </div>
        </div>
    </div>

    <!-- Modal Cập Nhật -->
    <div class="modal fade" id="updateModal" tabindex="-1">
        <div class="modal-dialog modal-lg">
            <div class="modal-content">
                <div class="modal-header">
                    <h5 class="modal-title">Cập Nhật Khách Hàng</h5>
                    <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
                </div>

                <div class="modal-body">
                    <div class="row">
                        <div class="col-md-6 mb-3">
                            <label class="form-label">Họ Và Tên</label>
                            <input type="text" class="form-control" value="Nguyễn Văn An" />
                        </div>

                        <div class="col-md-6 mb-3">
                            <label class="form-label">Email</label>
                            <input type="email" class="form-control" value="an.nguyen@gmail.com" />
                        </div>

                        <div class="col-md-6 mb-3">
                            <label class="form-label">Mật Khẩu</label>
                            <input type="password" class="form-control" value="123456" />
                        </div>

                        <div class="col-md-6 mb-3">
                            <label class="form-label">Số Điện Thoại</label>
                            <input type="text" class="form-control" value="0905123456" />
                        </div>

                        <div class="col-md-6 mb-3">
                            <label class="form-label">Ngày Sinh</label>
                            <input type="date" class="form-control" value="1999-05-10" />
                        </div>

                        <div class="col-md-6 mb-3">
                            <label class="form-label">CCCD</label>
                            <input type="text" class="form-control" value="201234567890" />
                        </div>
                    </div>
                </div>

                <div class="modal-footer">
                    <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Đóng</button>
                    <button type="button" class="btn btn-success" data-bs-dismiss="modal">Cập nhật </button>
                </div>
            </div>
        </div>
    </div>

    <!-- Modal Xóa -->
    <div class="modal fade" id="deleteModal" tabindex="-1">
        <div class="modal-dialog">
            <div class="modal-content">
                <div class="modal-header">
                    <h5 class="modal-title">Xóa Khách Hàng</h5>
                    <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
                </div>

                <div class="modal-body">
                    <div class="alert alert-danger">
                        Bạn có chắc chắn muốn xóa khách hàng <strong>Nguyễn Văn An</strong>?
                    </div>
                </div>

                <div class="modal-footer">
                    <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Đóng</button>

                    <button type="button" class="btn btn-danger" data-bs-dismiss="modal"> Xác nhận</button>
                </div>
            </div>
        </div>
    </div>

</asp:Content>
