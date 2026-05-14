<%@ Page Language="C#" MasterPageFile="~/Admin/Admin.Master" AutoEventWireup="true" CodeBehind="DichVu.aspx.cs" Inherits="DoAn.Admin.DichVu" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <div class="container-fluid mt-3">
        <asp:HiddenField ID="hdMaDichVu" runat="server" />
        <div class="row">
            <div class="col-lg-3">
                <div class="card radius-10 border-top border-0 border-3 border-info shadow-sm">
                    <div class="card-header">
                        <h4 class="card-title my-1"><asp:Literal ID="ltrTitle" runat="server" Text="THÊM DỊCH VỤ"></asp:Literal></h4>
                    </div>
                    <div class="card-body">
                        <div class="mb-3">
                            <label class="mb-1">Tên dịch vụ</label>
                            <asp:TextBox ID="txtTenDichVu" runat="server" CssClass="form-control" placeholder="Nhập tên"></asp:TextBox>
                        </div>
                        <div class="mb-3">
                            <label class="mb-1">Link hình ảnh</label>
                            <asp:TextBox ID="txtHinhAnh" runat="server" CssClass="form-control"></asp:TextBox>
                        </div>
                        <div class="mb-3">
                            <label class="mb-1">Giá bán (VNĐ)</label>
                            <asp:TextBox ID="txtGiaDichVu" runat="server" CssClass="form-control"></asp:TextBox>
                        </div>
                        <div class="mb-3">
                            <label class="mb-1">Mô tả</label>
                            <asp:TextBox ID="txtMoTa" runat="server" CssClass="form-control" TextMode="MultiLine" Rows="2"></asp:TextBox>
                        </div>
                        <div class="mb-3">
                            <label class="mb-1">Trạng thái</label>
                            <asp:DropDownList ID="ddlTinhTrang" runat="server" CssClass="form-select">
                                <asp:ListItem Text="Hiển thị" Value="1"></asp:ListItem>
                                <asp:ListItem Text="Tạm tắt" Value="0"></asp:ListItem>
                            </asp:DropDownList>
                        </div>
                    </div>
                    <div class="card-footer d-flex justify-content-end">
                        <asp:Button ID="btnLuu" runat="server" Text="Lưu dữ liệu" CssClass="btn btn-primary" OnClick="btnLuu_Click" />
                    </div>
                </div>
            </div>

            <div class="col-lg-9">
                <div class="card radius-10 border-top border-0 border-3 border-info shadow-sm">
                    <div class="card-header"><h4 class="card-title my-1">DANH SÁCH DỊCH VỤ</h4></div>
                    <div class="card-body table-responsive">
                        <table class="table table-bordered table-hover align-middle">
                            <thead class="table-primary text-center">
                                <tr>
                                    <th>#</th>
                                    <th>Tên dịch vụ</th>
                                    <th>Hình ảnh</th>
                                    <th>Giá</th>
                                    <th>Mô tả</th>
                                    <th>Tình trạng</th>
                                    <th>Action</th>
                                </tr>
                            </thead>
                            <tbody>
                                <asp:Repeater ID="rptDichVu" runat="server">
                                    <ItemTemplate>
                                        <tr>
                                            <td class="text-center"><%# Container.ItemIndex + 1 %></td>
                                            <td class="fw-bold"><%# Eval("TenDichVu") %></td>
                                            <td class="text-center">
                                                <img src='<%# Eval("HinhAnh") %>' class="rounded" style="width: 80px; height: 60px; object-fit: cover;" />
                                            </td>
                                            <td class="text-danger fw-bold"><%# Eval("GiaDichVu", "{0:0,0}") %>₫</td>
                                            <td class="small" style="max-width: 200px;"><%# Eval("MoTa") %></td>
                                            <td class="text-center">
                                                <span class='badge <%# Eval("TrangThai").ToString() == "1" ? "bg-success" : "bg-secondary" %>'>
                                                    <%# Eval("TrangThai").ToString() == "1" ? "Đang bán" : "Tạm ngưng" %>
                                                </span>
                                            </td>
                                            <td class="text-center text-nowrap">
                                                <asp:LinkButton ID="btnEdit" runat="server" CssClass="btn btn-sm btn-info text-light" CommandArgument='<%# Eval("MaDichVu") %>' OnClick="btnEdit_Click">Sửa</asp:LinkButton>
                                                <asp:LinkButton ID="btnDelete" runat="server" CssClass="btn btn-sm btn-danger ms-1" CommandArgument='<%# Eval("MaDichVu") %>' OnClick="btnDelete_Click" OnClientClick="return confirm('Xóa dịch vụ này?');">Xóa</asp:LinkButton>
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