<%@ Page Language="C#" MasterPageFile="~/Admin/Admin.Master" AutoEventWireup="true" CodeBehind="Phim.aspx.cs" Inherits="DoAn.Admin.Phim" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <div class="container-fluid mt-3">
        <!-- HiddenField để lưu ID phim khi Sửa/Xóa -->
        <asp:HiddenField ID="hdMaPhim" runat="server" />

        <div class="card radius-10 border-top border-0 border-3 border-primary shadow-sm">
            <div class="card-header d-flex justify-content-between align-items-center py-3">
                <h4 class="card-title my-1 fw-bold">DANH SÁCH PHIM</h4>
               <asp:LinkButton ID="btnMoModalThem" runat="server" CssClass="btn btn-primary fw-bold" 
                    OnClick="btnMoModalThem_Click" CausesValidation="false">
                    <i class="fa-solid fa-plus me-1"></i> Thêm phim mới
                </asp:LinkButton>
            </div>

            <div class="card-body">
                <div class="table-responsive">
                    <table class="table table-bordered table-hover align-middle">
                        <thead class="table-primary text-center text-nowrap">
                            <tr>
                                <th>#</th>
                                <th>Poster</th>
                                <th>Tên Phim</th>
                                <th>Thể Loại</th>
                                <th>Thời Lượng</th>
                                <th>Khởi Chiếu</th>
                                <th>Trạng Thái</th>
                                <th>Thao tác</th>
                            </tr>
                        </thead>
                        <tbody>
                            <asp:Repeater ID="rptPhim" runat="server">
                                <ItemTemplate>
                                    <tr class="text-center">
                                        <td><%# Container.ItemIndex + 1 %></td>
                                        <td>
                                           <img src='<%# ResolveUrl(Eval("HinhAnh").ToString()) %>' alt="Poster" class="rounded shadow-sm" style="width: 60px; height: 85px; object-fit: cover;" />
                                        </td>
                                        <td class="text-start fw-bold text-primary" style="max-width: 200px;"><%# Eval("TenPhim") %></td>
                                        <td><%# Eval("TheLoai") %></td>
                                        <td><%# Eval("ThoiLuong") %> phút</td>
                                        <td><%# Eval("NgayPhatHanh", "{0:dd/MM/yyyy}") %></td>
                                        <td>
                                            <span class='badge <%# Eval("TrangThai").ToString() == "2" ? "bg-success" : (Eval("TrangThai").ToString() == "1" ? "bg-info text-dark" : "bg-secondary") %>'>
                                                <%# Eval("TrangThai").ToString() == "2" ? "Đang chiếu" : (Eval("TrangThai").ToString() == "1" ? "Sắp chiếu" : "Ngưng chiếu") %>
                                            </span>
                                        </td>
                                        <td class="text-nowrap">
                                            <asp:LinkButton ID="btnEdit" runat="server" CssClass="btn btn-sm btn-info text-white" 
                                                CommandArgument='<%# Eval("MaPhim") %>' OnClick="btnEdit_Click">
                                                <i class="fa-solid fa-pen-to-square"></i> Sửa
                                            </asp:LinkButton>
                                            
                                            <asp:LinkButton ID="btnDelete" runat="server" CssClass="btn btn-sm btn-danger ms-1" 
                                                OnClientClick="return confirm('Bạn có chắc chắn muốn xóa bộ phim này?');"
                                                CommandArgument='<%# Eval("MaPhim") %>' OnClick="btnDelete_Click">
                                                <i class="fa-solid fa-trash"></i> Xóa
                                            </asp:LinkButton>
                                        </td>
                                    </tr>
                                </ItemTemplate>
                            </asp:Repeater>
                        </tbody>
                    </table>
                </div>
            </div>
        </div>

        <!-- MODAL THÊM/SỬA PHIM -->
        <div class="modal fade" id="phimModal" tabindex="-1" aria-hidden="true">
            <div class="modal-dialog modal-xl"> <!-- Dùng modal-xl cho rộng -->
                <div class="modal-content border-0 shadow-lg">
                    <div class="modal-header bg-primary text-white">
                        <h5 class="modal-title fw-bold">
                            <asp:Literal ID="ltrModalTitle" runat="server" Text="THÊM PHIM MỚI"></asp:Literal>
                        </h5>
                        <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal"></button>
                    </div>

                    <div class="modal-body p-4 bg-light">
                        <div class="row g-3">
                            <!-- Cột Trái -->
                            <div class="col-md-6">
                                <label class="form-label fw-bold">Tên phim <span class="text-danger">*</span></label>
                                <asp:TextBox ID="txtTenPhim" runat="server" CssClass="form-control"></asp:TextBox>
                            </div>
                            
                            <div class="col-md-3">
                                <label class="form-label fw-bold">Thể loại <span class="text-danger">*</span></label>
                                <asp:TextBox ID="txtTheLoai" runat="server" CssClass="form-control" placeholder="VD: Hành động, Hài..."></asp:TextBox>
                            </div>

                            <div class="col-md-3">
                                <label class="form-label fw-bold">Thời lượng (Phút) <span class="text-danger">*</span></label>
                                <asp:TextBox ID="txtThoiLuong" runat="server" CssClass="form-control" TextMode="Number"></asp:TextBox>
                            </div>

                            <div class="col-md-6">
                                <label class="form-label fw-bold">Đạo diễn</label>
                                <asp:TextBox ID="txtDaoDien" runat="server" CssClass="form-control"></asp:TextBox>
                            </div>

                            <div class="col-md-6">
                                <label class="form-label fw-bold">Quốc gia</label>
                                <asp:TextBox ID="txtQuocGia" runat="server" CssClass="form-control"></asp:TextBox>
                            </div>

                            <div class="col-md-12">
                                <label class="form-label fw-bold">Link Hình ảnh (Poster) <span class="text-danger">*</span></label>
                                <asp:TextBox ID="txtHinhAnh" runat="server" CssClass="form-control" placeholder="Nhập URL hình ảnh"></asp:TextBox>
                            </div>

                            <div class="col-md-12">
                                <label class="form-label fw-bold">Link Trailer (YouTube)</label>
                                <asp:TextBox ID="txtTrailer" runat="server" CssClass="form-control" placeholder="VD: https://www.youtube.com/embed/..."></asp:TextBox>
                            </div>

                            <div class="col-md-6">
                                <label class="form-label fw-bold">Ngày phát hành</label>
                                <asp:TextBox ID="txtNgayPhatHanh" runat="server" CssClass="form-control" TextMode="Date"></asp:TextBox>
                            </div>

                            <div class="col-md-6">
                                <label class="form-label fw-bold">Trạng thái <span class="text-danger">*</span></label>
                                <asp:DropDownList ID="ddlTrangThai" runat="server" CssClass="form-select border-primary">
                                    <asp:ListItem Text="Sắp chiếu" Value="1"></asp:ListItem>
                                    <asp:ListItem Text="Đang chiếu" Value="2"></asp:ListItem>
                                    <asp:ListItem Text="Ngưng chiếu" Value="0"></asp:ListItem>
                                </asp:DropDownList>
                            </div>

                            <div class="col-md-12">
                                <label class="form-label fw-bold">Nội dung / Mô tả</label>
                                <asp:TextBox ID="txtMoTa" runat="server" CssClass="form-control" TextMode="MultiLine" Rows="4"></asp:TextBox>
                            </div>
                        </div>
                    </div>

                    <div class="modal-footer bg-white">
                        <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Đóng</button>
                        <asp:Button ID="btnLuu" runat="server" Text="Lưu dữ liệu phim" CssClass="btn btn-primary fw-bold" OnClick="btnLuu_Click" />
                    </div>
                </div>
            </div>
        </div>

    </div>

    <!-- Script mở Modal -->
    <script type="text/javascript">
        function openModal() {
            var myModal = new bootstrap.Modal(document.getElementById('phimModal'));
            myModal.show();
        }
    </script>
</asp:Content>