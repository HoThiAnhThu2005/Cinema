<%@ Page Language="C#" MasterPageFile="~/Admin/Admin.Master" AutoEventWireup="true" CodeBehind="Ghe.aspx.cs" Inherits="DoAn.Admin.Ghế" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <div class="container">
        <asp:HiddenField ID="hdMaGhe" runat="server" />
        <div class="row">
            <!-- FORM THÊM / SỬA -->
            <div class="col-lg-4">
                <div class="card radius-10 border-top border-0 border-3 border-info">
                    <div class="card-header">
                        <h4 class="my-1"><asp:Literal ID="ltrTitle" runat="server" Text="THÊM GHẾ MỚI"></asp:Literal></h4>
                    </div>
                    <div class="card-body">
                        <div class="mb-2">
                            <label class="fw-bold">Tên Ghế</label>
                            <asp:TextBox ID="txtTenGhe" runat="server" CssClass="form-control mt-1" placeholder="Ví dụ: A1"></asp:TextBox>
                        </div>
                        <div class="mb-2">
                            <label class="fw-bold">Giá Ghế (VNĐ)</label>
                            <asp:TextBox ID="txtGiaGhe" runat="server" CssClass="form-control mt-1" placeholder="Nhập giá tiền"></asp:TextBox>
                        </div>
                        <div class="mb-2">
                            <label class="fw-bold">Thuộc Phòng</label>
                            <asp:DropDownList ID="ddlPhongChieu" runat="server" CssClass="form-select mt-1"></asp:DropDownList>
                        </div>
                        <div class="mb-2">
                            <label class="fw-bold">Tình Trạng</label>
                            <asp:DropDownList ID="ddlTinhTrang" runat="server" CssClass="form-select mt-1">
                                <asp:ListItem Text="Hoạt Động" Value="1"></asp:ListItem>
                                <asp:ListItem Text="Tạm Dừng" Value="0"></asp:ListItem>
                            </asp:DropDownList>
                        </div>
                    </div>
                    <div class="card-footer text-end">
                        <asp:Button ID="btnLuu" runat="server" Text="Lưu dữ liệu" CssClass="btn btn-primary" OnClick="btnLuu_Click" />
                    </div>
                </div>
            </div>

            <!-- DANH SÁCH GHẾ -->
            <div class="col-lg-8">
                <div class="card radius-10 border-top border-0 border-3 border-info">
                    <div class="card-header d-flex justify-content-between align-items-center">
                        <h4 class="my-1">DANH SÁCH GHẾ</h4>
                        <div class="d-flex align-items-center">
                            <span class="me-2 text-nowrap">Lọc phòng:</span>
                            <asp:DropDownList ID="ddlLocPhong" runat="server" CssClass="form-select form-select-sm" AutoPostBack="true" OnSelectedIndexChanged="ddlLocPhong_SelectedIndexChanged"></asp:DropDownList>
                        </div>
                    </div>
                    <div class="table-responsive">
                        <table class="table table-bordered table-hover align-middle">
                            <thead>
                                <tr class="bg-primary text-light text-nowrap text-center">
                                    <th>#</th>
                                    <th>Tên Ghế</th>
                                    <th>Giá Ghế</th>
                                    <th>Phòng</th>
                                    <th>Tình Trạng</th>
                                    <th>Action</th>
                                </tr>
                            </thead>
                            <tbody>
                                <asp:Repeater ID="rptGhe" runat="server">
                                    <ItemTemplate>
                                        <tr class="text-center">
                                            <td><%# Container.ItemIndex + 1 %></td>
                                            <td class="fw-bold"><%# Eval("TenGhe") %></td>
                                            <td><%# Eval("GiaGhe", "{0:0,0}") %>₫</td>
                                            <td><%# Eval("TenPhong") %></td>
                                            <td>
                                                <span class='badge <%# Eval("TrangThai").ToString() == "1" ? "bg-success" : "bg-secondary" %>'>
                                                    <%# Eval("TrangThai").ToString() == "1" ? "Hoạt Động" : "Tạm Dừng" %>
                                                </span>
                                            </td>
                                            <td class="text-nowrap">
                                                <asp:LinkButton ID="btnEdit" runat="server" CssClass="btn btn-sm btn-info text-light" 
                                                    CommandArgument='<%# Eval("MaGhe") %>' OnClick="btnEdit_Click">Sửa</asp:LinkButton>
                                                <asp:LinkButton ID="btnDelete" runat="server" CssClass="btn btn-sm btn-danger ms-1" 
                                                    OnClientClick="return confirm('Xóa ghế này?');"
                                                    CommandArgument='<%# Eval("MaGhe") %>' OnClick="btnDelete_Click">Xóa</asp:LinkButton>
                                            </td>
                                        </tr>
                                    </ItemTemplate>
                                </asp:Repeater>
                            </tbody>
                        </table>
                    </div>
                </div>
            </div>
        </div>
    </div>
</asp:Content>