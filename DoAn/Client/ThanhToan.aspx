<%@ Page Language="C#" MasterPageFile="~/Client/Site.Master" AutoEventWireup="true" CodeBehind="ThanhToan.aspx.cs" Inherits="DoAn.Client.ThanhToan" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <div class="container py-5">
        <div class="row">
            <!-- THÔNG TIN ĐẶT VÉ -->
            <div class="col-lg-8 mb-4">
                <div class="card shadow border-0 rounded-4">
                    <div class="card-header bg-dark text-white py-3 rounded-top-4">
                        <h3 class="mb-0 fw-bold">
                            <i class="fa-solid fa-film"></i> Thông Tin Đặt Vé
                        </h3>
                    </div>
                    <div class="card-body">
                        <!-- PHIM -->
                        <div class="row mb-4">
                            <div class="col-md-3 text-center">
                                <asp:Image ID="imgPhim" runat="server" CssClass="img-fluid rounded shadow" style="height:250px; object-fit:cover; width: 100%;" />
                            </div>
                            <div class="col-md-9">
                                <h3 class="fw-bold text-danger mb-3">
                                    <asp:Literal ID="ltrTenPhim" runat="server"></asp:Literal>
                                </h3>
                                <table class="table table-bordered">
                                    <tr>
                                        <th width="30%">Suất chiếu</th>
                                        <td><asp:Literal ID="ltrSuatChieu" runat="server"></asp:Literal></td>
                                    </tr>
                                    <tr>
                                        <th>Ngày chiếu</th>
                                        <td><asp:Literal ID="ltrNgayChieu" runat="server"></asp:Literal></td>
                                    </tr>
                                    <tr>
                                        <th>Rạp</th>
                                        <td>DZCinema Đà Nẵng</td>
                                    </tr>
                                    <tr>
                                        <th>Ghế đã chọn</th>
                                        <td>
                                            <asp:Literal ID="ltrGhe" runat="server"></asp:Literal>
                                        </td>
                                    </tr>
                                    <tr>
                                        <th>Tổng tiền ghế</th>
                                        <td class="fw-bold text-danger">
                                            <asp:Literal ID="ltrGiaVe" runat="server"></asp:Literal>
                                        </td>
                                    </tr>
                                </table>
                            </div>
                        </div>

                        <!-- DỊCH VỤ ĐI KÈM -->
                        <h4 class="fw-bold mb-3">
                            <i class="fa-solid fa-burger text-success"></i> Dịch Vụ Đi Kèm
                        </h4>
                        <table class="table table-striped table-bordered align-middle">
                            <thead class="table-dark">
                                <tr>
                                    <th>Dịch vụ</th>
                                    <th width="20%" class="text-center">Số lượng</th>
                                    <th width="25%" class="text-end">Thành tiền</th>
                                </tr>
                            </thead>
                            <tbody>
                                <asp:Repeater ID="rptDichVuDaChon" runat="server">
                                    <ItemTemplate>
                                        <tr>
                                            <td><%# Eval("TenDichVu") %></td>
                                            <td class="text-center"><%# Eval("SoLuong") %></td>
                                            <td class="text-end"><%# Eval("ThanhTien", "{0:0,0}") %> ₫</td>
                                        </tr>
                                    </ItemTemplate>
                                </asp:Repeater>
                                <tr runat="server" id="trKhongDichVu" visible="false">
                                    <td colspan="3" class="text-center text-muted">Không chọn dịch vụ kèm theo.</td>
                                </tr>
                            </tbody>
                        </table>
                    </div>
                </div>
            </div>

            <!-- THANH TOÁN -->
            <div class="col-lg-4">
                <div class="card shadow border-0 rounded-4 sticky-top" style="top:20px;">
                    <div class="card-header bg-danger text-white py-3 rounded-top-4">
                        <h3 class="mb-0 fw-bold text-center">
                            <i class="fa-solid fa-credit-card"></i> Thanh Toán
                        </h3>
                    </div>
                    <div class="card-body text-center">
                        
                        <!-- TỔNG TIỀN -->
                        <div class="mb-4">
                            <h5 class="text-muted">Tổng thanh toán</h5>
                            <h1 class="fw-bold text-danger">
                                <asp:Label ID="lblTongTien" runat="server" Text="0"></asp:Label>
                            </h1>
                            <asp:Label ID="lblGiamGia" runat="server" CssClass="text-success fw-bold d-block mt-2" Visible="false"></asp:Label>
                        </div>

                        <!-- VOUCHER -->
                        <div class="d-flex mb-4">
                            <asp:TextBox ID="txtVoucher" runat="server" CssClass="form-control me-2" placeholder="Nhập mã voucher (VD: DZ10)"></asp:TextBox>
                            <asp:Button ID="btnVoucher" runat="server" Text="Áp Dụng" CssClass="btn btn-info text-light text-nowrap" OnClick="btnVoucher_Click" />
                        </div>
                        <hr style="border: 1px dashed;" />

                        <!-- QR VÀ TT CK -->
                        <div class="border rounded-4 p-3 bg-light mb-4">
                            <!-- Chỗ này bạn có thể thay bằng mã QR thật sinh ra theo số tiền -->
                            <img src='<%= ResolveUrl("~/Image/QR.jpg") %>' alt="QR Code" class="img-fluid" style="max-width:200px;" />
                        </div>
                        <div class="text-start">
                            <div class="mb-2"><strong>Ngân hàng:</strong> MB Bank</div>
                            <div class="mb-2"><strong>Số tài khoản:</strong> 123456789</div>
                            <div class="mb-2"><strong>Chủ tài khoản:</strong> DZCINEMA</div>
                            <div class="mb-2 text-primary"><strong>Nội dung CK:</strong> <asp:Literal ID="ltrNoiDungCK" runat="server"></asp:Literal></div>
                        </div>
                    </div>
                    
                    <div class="card-footer bg-white border-0 pb-4">
                        <asp:Button ID="btnXacNhan" runat="server" Text="Xác Nhận Thanh Toán" CssClass="btn btn-success w-100 btn-lg fw-bold" OnClick="btnXacNhan_Click" />
                    </div>
                </div>
            </div>
        </div>
    </div>
</asp:Content>