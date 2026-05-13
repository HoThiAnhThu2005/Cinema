<%@ Page Language="C#" MasterPageFile="~/Admin/Admin.Master" AutoEventWireup="true" CodeBehind="NhanVien.aspx.cs" Inherits="DoAn.Admin.NhanVien" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <div class="container">
        <div class="row">
            <div class="col-lg-12">
                <div class="card radius-10 border-top border-0 border-3 border-info">
                    <div class="card-header d-flex justify-content-between">
                        <h4 class="mt-2"><b>DANH SÁCH NHÂN VIÊN</b></h4>

                        <button type="button" class="btn btn-primary" data-bs-toggle="modal" data-bs-target="#addModal">
                            Thêm nhân viên
                        </button>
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
                                        <th class="text-center">Địa Chỉ</th>
                                        <th class="text-center">Ngày Sinh</th>
                                        <th class="text-center">Chức Vụ</th>
                                        <th class="text-center">Tình Trạng</th>
                                        <th class="text-center">Action</th>
                                    </tr>
                                </thead>

                                <tbody>

                                    <tr class="text-nowrap">
                                        <th class="align-middle text-center">1</th>
                                        <td class="align-middle">Nguyễn Quốc Long</td>
                                        <td class="align-middle">quoclong@gmail.com</td>
                                        <td class="align-middle text-center">0901234567</td>
                                        <td class="align-middle">12 Lê Duẩn, Q.1, TP.HCM</td>
                                        <td class="align-middle text-center">1995-02-15</td>
                                        <td class="align-middle">Admin</td>
                                        <td class="align-middle text-center">
                                            <button class="btn btn-info w-100 text-light">Hoạt động</button>
                                        </td>
                                        <td class="align-middle text-center">
                                            <button type="button" class="btn btn-success me-2" data-bs-toggle="modal" data-bs-target="#updateModal">
                                                Cập nhật
                                            </button>

                                            <button type="button" class="btn btn-danger" data-bs-toggle="modal" data-bs-target="#deleteModal">
                                                Xóa
                                            </button>
                                        </td>
                                    </tr>

                                    <tr class="text-nowrap">
                                        <th class="align-middle text-center">2</th>
                                        <td class="align-middle">Trần Minh Khoa</td>
                                        <td class="align-middle">khoa.tran@gmail.com</td>
                                        <td class="align-middle text-center">0911222333</td>
                                        <td class="align-middle">45 Nguyễn Huệ, Q.1, TP.HCM</td>
                                        <td class="align-middle text-center">1997-08-21</td>
                                        <td class="align-middle">Quản lý</td>
                                        <td class="align-middle text-center">
                                            <button class="btn btn-info w-100 text-light">Hoạt động</button>
                                        </td>
                                        <td class="align-middle text-center">
                                            <button class="btn btn-success me-2" data-bs-toggle="modal" data-bs-target="#updateModal">
                                                Cập nhật
                                            </button>

                                            <button class="btn btn-danger" data-bs-toggle="modal" data-bs-target="#deleteModal">
                                                Xóa
                                            </button>
                                        </td>
                                    </tr>

                                    <tr class="text-nowrap">
                                        <th class="align-middle text-center">3</th>
                                        <td class="align-middle">Lê Thị Hồng</td>
                                        <td class="align-middle">hong.le@gmail.com</td>
                                        <td class="align-middle text-center">0933444555</td>
                                        <td class="align-middle">89 Trần Hưng Đạo, Q.5, TP.HCM</td>
                                        <td class="align-middle text-center">1999-06-10</td>
                                        <td class="align-middle">Nhân viên bán vé</td>
                                        <td class="align-middle text-center">
                                            <button class="btn btn-warning w-100 text-dark">Tạm tắt</button>
                                        </td>
                                        <td class="align-middle text-center">
                                            <button class="btn btn-success me-2" data-bs-toggle="modal" data-bs-target="#updateModal">
                                                Cập nhật
                                            </button>

                                            <button class="btn btn-danger" data-bs-toggle="modal" data-bs-target="#deleteModal">
                                                Xóa
                                            </button>
                                        </td>
                                    </tr>

                                    <tr class="text-nowrap">
                                        <th class="align-middle text-center">4</th>
                                        <td class="align-middle">Phạm Gia Bảo</td>
                                        <td class="align-middle">bao.pham@gmail.com</td>
                                        <td class="align-middle text-center">0944555666</td>
                                        <td class="align-middle">120 Điện Biên Phủ, Bình Thạnh</td>
                                        <td class="align-middle text-center">1998-11-25</td>
                                        <td class="align-middle">Nhân viên kỹ thuật</td>
                                        <td class="align-middle text-center">
                                            <button class="btn btn-info w-100 text-light">Hoạt động</button>
                                        </td>
                                        <td class="align-middle text-center">
                                            <button class="btn btn-success me-2" data-bs-toggle="modal" data-bs-target="#updateModal">
                                                Cập nhật
                                            </button>

                                            <button class="btn btn-danger" data-bs-toggle="modal" data-bs-target="#deleteModal">
                                                Xóa
                                            </button>
                                        </td>
                                    </tr>

                                    <tr class="text-nowrap">
                                        <th class="align-middle text-center">5</th>
                                        <td class="align-middle">Đặng Thu Trang</td>
                                        <td class="align-middle">trang.dang@gmail.com</td>
                                        <td class="align-middle text-center">0977888999</td>
                                        <td class="align-middle">22 Võ Văn Tần, Q.3, TP.HCM</td>
                                        <td class="align-middle text-center">2000-01-05</td>
                                        <td class="align-middle">Nhân viên bán đồ ăn</td>
                                        <td class="align-middle text-center">
                                            <button class="btn btn-info w-100 text-light">Hoạt động</button>
                                        </td>
                                        <td class="align-middle text-center">
                                            <button class="btn btn-success me-2" data-bs-toggle="modal" data-bs-target="#updateModal">
                                                Cập nhật
                                            </button>

                                            <button class="btn btn-danger" data-bs-toggle="modal" data-bs-target="#deleteModal">
                                                Xóa
                                            </button>
                                        </td>
                                    </tr>

                                    <tr class="text-nowrap">
                                        <th class="align-middle text-center">6</th>
                                        <td class="align-middle">Ngô Văn Nam</td>
                                        <td class="align-middle">nam.ngo@gmail.com</td>
                                        <td class="align-middle text-center">0988999000</td>
                                        <td class="align-middle">77 Phạm Văn Đồng, Thủ Đức</td>
                                        <td class="align-middle text-center">1996-04-18</td>
                                        <td class="align-middle">Nhân viên soát vé</td>
                                        <td class="align-middle text-center">
                                            <button class="btn btn-info w-100 text-light">Hoạt động</button>
                                        </td>
                                        <td class="align-middle text-center">
                                            <button class="btn btn-success me-2" data-bs-toggle="modal" data-bs-target="#updateModal">
                                                Cập nhật
                                            </button>

                                            <button class="btn btn-danger" data-bs-toggle="modal" data-bs-target="#deleteModal">
                                                Xóa
                                            </button>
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
                    <h5 class="modal-title">Thêm Nhân Viên Mới</h5>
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
                            <label class="form-label">Xác Nhận Mật Khẩu</label>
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
                            <label class="form-label">Địa Chỉ</label>
                            <input type="text" class="form-control" />
                        </div>

                        <div class="col-md-6 mb-3">
                            <label class="form-label">Tình Trạng</label>

                            <select class="form-select">
                                <option value="1">Hoạt động</option>
                                <option value="0">Tạm tắt</option>
                            </select>
                        </div>

                        <div class="col-md-12 mb-3">
                            <label class="form-label">Chức Vụ</label>
                            <select class="form-select">
                                <option>Admin</option>
                                <option>Quản lý</option>
                                <option>Nhân viên bán vé</option>
                                <option>Nhân viên kỹ thuật</option>
                                <option>Nhân viên bán đồ ăn</option>
                                <option>Nhân viên soát vé</option>
                            </select>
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
                    <h5 class="modal-title">Cập Nhật Thông Tin Nhân Viên</h5>

                    <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
                </div>

                <div class="modal-body">
                    <div class="row">
                        <div class="col-md-6 mb-3">
                            <label class="form-label">Họ Và Tên</label>
                            <input type="text" class="form-control" value="Nguyễn Quốc Long" />
                        </div>

                        <div class="col-md-6 mb-3">
                            <label class="form-label">Email</label>
                            <input type="email" class="form-control" value="quoclong@gmail.com" />
                        </div>

                        <div class="col-md-6 mb-3">
                            <label class="form-label">Số Điện Thoại</label>
                            <input type="text" class="form-control" value="0901234567" />
                        </div>

                        <div class="col-md-6 mb-3">
                            <label class="form-label">Ngày Sinh</label>
                            <input type="date" class="form-control" value="1995-02-15" />
                        </div>

                        <div class="col-md-6 mb-3">
                            <label class="form-label">Địa Chỉ</label>
                            <input type="text" class="form-control" value="12 Lê Duẩn, Q.1, TP.HCM" />
                        </div>

                        <div class="col-md-6 mb-3">
                            <label class="form-label">Tình Trạng</label>
                            <select class="form-select">
                                <option selected>Hoạt động</option>
                                <option>Tạm tắt</option>
                            </select>
                        </div>

                        <div class="col-md-12 mb-3">
                            <label class="form-label">Chức Vụ</label>
                            <select class="form-select">
                                <option selected>Admin</option>
                                <option>Quản lý</option>
                                <option>Nhân viên bán vé</option>
                                <option>Nhân viên kỹ thuật</option>
                                <option>Nhân viên bán đồ ăn</option>
                                <option>Nhân viên soát vé</option>
                            </select>
                        </div>
                    </div>
                </div>

                <div class="modal-footer">
                    <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Đóng</button>
                    <button type="button" class="btn btn-success" data-bs-dismiss="modal">Cập nhật</button>
                </div>
            </div>
        </div>
    </div>

    <!-- Modal Xóa -->
    <div class="modal fade" id="deleteModal" tabindex="-1">
        <div class="modal-dialog">
            <div class="modal-content">
                <div class="modal-header">
                    <h5 class="modal-title">Xóa Nhân Viên</h5>
                    <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
                </div>

                <div class="modal-body">
                    <div class="alert alert-danger">
                        Bạn có chắc chắn muốn xóa nhân viên <strong>Nguyễn Quốc Long</strong>?
                    </div>
                </div>

                <div class="modal-footer">
                    <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Đóng</button>

                    <button type="button" class="btn btn-danger" data-bs-dismiss="modal">Xác nhận</button>
                </div>
            </div>
        </div>
    </div>
</asp:Content>
