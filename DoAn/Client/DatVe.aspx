<%@ Page Language="C#" MasterPageFile="~/Client/Site.Master" AutoEventWireup="true" CodeBehind="DatVe.aspx.cs" Inherits="DoAn.Client.DatVe" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <style>
        .seat {
            width: 45px;
            height: 45px;
            margin: 5px;
            display: inline-flex;
            align-items: center;
            justify-content: center;
            border-radius: 8px;
            cursor: pointer;
            font-weight: bold;
            font-size: 14px;
            transition: all 0.3s;
        }
        .seat-available { background-color: #e2e8f0; color: #475569; border: 1px solid #cbd5e1; }
        .seat-available:hover { background-color: #cbd5e1; }
        .seat-selected { background-color: #f97316; color: white; border: 1px solid #c2410c; }
        .seat-booked { background-color: #94a3b8; color: white; cursor: not-allowed; border: 1px solid #64748b; }
        
        .quantity-btn { width: 30px; height: 30px; padding: 0; display: flex; align-items: center; justify-content: center; }
    </style>

    <div class="container mt-4">
        <!-- Hidden fields để lưu trữ dữ liệu sang Server -->
        <asp:HiddenField ID="hdMaSuatChieu" runat="server" />
        <asp:HiddenField ID="hdGheDaChon" runat="server" /> <!-- Chứa danh sách ID ghế, VD: 12,15,16 -->
        <asp:HiddenField ID="hdTongTienGhe" runat="server" Value="0" />
        <asp:HiddenField ID="hdDanhSachDichVu" runat="server" /> <!-- Chứa JSON dịch vụ -->

        <div class="row">
            <!-- CỘT TRÁI: SƠ ĐỒ GHẾ VÀ DỊCH VỤ -->
            <div class="col-lg-8">
                <!-- SƠ ĐỒ GHẾ -->
                <div class="card shadow-sm mb-4">
                    <div class="card-header bg-dark text-white text-center py-3">
                        <h4 class="mb-0 fw-bold">MÀN HÌNH</h4>
                    </div>
                    <div class="card-body text-center overflow-auto">
                        <!-- Literal chứa sơ đồ ghế HTML được sinh ra từ C# -->
                        <div class="d-flex flex-column align-items-center">
                            <asp:Literal ID="ltrSoDoGhe" runat="server"></asp:Literal>
                        </div>

                        <!-- Chú thích -->
                        <div class="d-flex justify-content-center gap-4 mt-4 pt-3 border-top">
                            <div class="d-flex align-items-center">
                                <div class="seat seat-available" style="width: 25px; height: 25px;"></div>
                                <span class="ms-2">Ghế trống</span>
                            </div>
                            <div class="d-flex align-items-center">
                                <div class="seat seat-selected" style="width: 25px; height: 25px;"></div>
                                <span class="ms-2">Đang chọn</span>
                            </div>
                            <div class="d-flex align-items-center">
                                <div class="seat seat-booked" style="width: 25px; height: 25px;"></div>
                                <span class="ms-2">Đã bán</span>
                            </div>
                        </div>
                    </div>
                </div>

                <!-- DỊCH VỤ (BẮP NƯỚC) -->
                <div class="card border-top border-5 border-success shadow-sm mb-4">
                    <div class="card-body">
                        <h4 class="mb-3 fw-bold"><i class="fa-solid fa-burger text-success"></i> Dịch Vụ Đi Kèm</h4>
                        
                        <asp:Repeater ID="rptDichVu" runat="server">
                            <ItemTemplate>
                                <div class="card mb-3">
                                    <div class="row g-0 align-items-center">
                                        <div class="col-md-3">
                                            <img src='<%# Eval("HinhAnh") %>' class="img-fluid rounded-start" style="height: 120px; width: 100%; object-fit: cover;">
                                        </div>
                                        <div class="col-md-9">
                                            <div class="card-body d-flex justify-content-between align-items-center py-2">
                                                <div>
                                                    <h5 class="card-title fw-bold mb-1"><%# Eval("TenDichVu") %></h5>
                                                    <p class="text-danger fw-bold mb-0" data-price='<%# Eval("GiaDichVu", "{0:0}") %>'><%# Eval("GiaDichVu", "{0:0,0}") %>₫</p>
                                                </div>
                                                <div class="d-flex align-items-center">
                                                    <button type="button" class="btn btn-outline-secondary quantity-btn" onclick="updateQty(this, -1, <%# Eval("MaDichVu") %>)">-</button>
                                                    <input type="text" class="form-control text-center mx-2 qty-input" value="0" readonly style="width: 50px; height: 30px;" data-id='<%# Eval("MaDichVu") %>' data-name='<%# Eval("TenDichVu") %>' data-price='<%# Eval("GiaDichVu", "{0:0}") %>' />
                                                    <button type="button" class="btn btn-outline-success quantity-btn" onclick="updateQty(this, 1, <%# Eval("MaDichVu") %>)">+</button>
                                                </div>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                            </ItemTemplate>
                        </asp:Repeater>
                    </div>
                </div>
            </div>

            <!-- CỘT PHẢI: TỔNG KẾT THANH TOÁN -->
            <div class="col-lg-4">
                <div class="card shadow border-0 rounded-4 sticky-top" style="top: 20px;">
                    <div class="card-header bg-danger text-white py-3 rounded-top-4 text-center">
                        <h4 class="mb-0 fw-bold"><i class="fa-solid fa-ticket"></i> THÔNG TIN ĐẶT VÉ</h4>
                    </div>
                    <div class="card-body">
                        <h5 class="fw-bold text-danger mb-1"><asp:Literal ID="ltrTenPhim" runat="server"></asp:Literal></h5>
                        <p class="text-muted mb-3"><asp:Literal ID="ltrThongTinSuat" runat="server"></asp:Literal></p>
                        
                        <div class="d-flex justify-content-between mb-2">
                            <span class="fw-bold">Rạp:</span>
                            <span>DZCinema Đà Nẵng</span>
                        </div>
                        <div class="d-flex justify-content-between mb-2 border-bottom pb-2">
                            <span class="fw-bold">Phòng chiếu:</span>
                            <span><asp:Literal ID="ltrTenPhong" runat="server"></asp:Literal></span>
                        </div>

                        <div class="mt-3">
                            <span class="fw-bold d-block mb-1">Ghế đã chọn:</span>
                            <div id="selected-seats-display" class="text-primary fw-bold" style="min-height: 24px;">Chưa chọn ghế</div>
                        </div>

                        <div class="mt-3 border-bottom pb-2">
                            <span class="fw-bold d-block mb-1">Dịch vụ:</span>
                            <div id="selected-services-display" class="small text-muted" style="min-height: 24px;">Không có</div>
                        </div>

                        <div class="d-flex justify-content-between mt-4">
                            <h5 class="fw-bold">Tổng cộng:</h5>
                            <h4 id="total-price-display" class="fw-bold text-danger">0₫</h4>
                        </div>
                    </div>
                    <div class="card-footer bg-white border-0 pb-4 pt-0">
                        <asp:Button ID="btnTiepTuc" runat="server" Text="Tiếp Tục Thanh Toán" CssClass="btn btn-warning w-100 fw-bold py-2" OnClick="btnTiepTuc_Click" OnClientClick="return kiemTraDatVe();" />
                    </div>
                </div>
            </div>
        </div>
    </div>

    <!-- JAVASCRIPT XỬ LÝ GHẾ VÀ GIÁ TIỀN -->
    <script>
        let selectedSeats = []; // Mảng chứa ID ghế
        let selectedSeatNames = []; // Mảng chứa Tên ghế
        let totalSeatPrice = 0;
        let totalServicePrice = 0;
        let servicesData = {}; // Object chứa dịch vụ đã chọn { id: { name, price, qty } }

        // 1. Hàm click chọn ghế
        function selectSeat(element, seatId, seatName, seatPrice) {
            // Bỏ qua nếu ghế đã bán
            if (element.classList.contains('seat-booked')) return;

            if (element.classList.contains('seat-selected')) {
                // Hủy chọn
                element.classList.remove('seat-selected');
                element.classList.add('seat-available');
                selectedSeats = selectedSeats.filter(id => id !== seatId);
                selectedSeatNames = selectedSeatNames.filter(name => name !== seatName);
                totalSeatPrice -= seatPrice;
            } else {
                // Thêm vào danh sách chọn
                element.classList.remove('seat-available');
                element.classList.add('seat-selected');
                selectedSeats.push(seatId);
                selectedSeatNames.push(seatName);
                totalSeatPrice += seatPrice;
            }
            updateSummary();
        }

        // 2. Hàm tăng giảm bắp nước
        function updateQty(btn, change, serviceId) {
            const input = btn.parentElement.querySelector('.qty-input');
            let currentQty = parseInt(input.value);
            let newQty = currentQty + change;
            
            if (newQty < 0) newQty = 0;
            input.value = newQty;

            const name = input.getAttribute('data-name');
            const price = parseFloat(input.getAttribute('data-price'));

            if (newQty > 0) {
                servicesData[serviceId] = { name: name, price: price, qty: newQty };
            } else {
                delete servicesData[serviceId];
            }

            // Tính lại tổng tiền dịch vụ
            totalServicePrice = 0;
            for (let id in servicesData) {
                totalServicePrice += (servicesData[id].price * servicesData[id].qty);
            }
            updateSummary();
        }

        // 3. Cập nhật giao diện tổng kết và gán vào HiddenField để đưa lên Server
        function updateSummary() {
            // Cập nhật Ghế
            document.getElementById('selected-seats-display').innerText = selectedSeatNames.length > 0 ? selectedSeatNames.join(', ') : "Chưa chọn ghế";
            document.getElementById('<%= hdGheDaChon.ClientID %>').value = selectedSeats.join(',');
            document.getElementById('<%= hdTongTienGhe.ClientID %>').value = totalSeatPrice;

            // Cập nhật Dịch Vụ
            let serviceHtml = "";
            let serviceArray = [];
            for (let id in servicesData) {
                let sv = servicesData[id];
                serviceHtml += `<div>${sv.qty}x ${sv.name}</div>`;
                serviceArray.push({ id: id, qty: sv.qty, price: sv.price });
            }
            document.getElementById('selected-services-display').innerHTML = serviceHtml !== "" ? serviceHtml : "Không có";
            document.getElementById('<%= hdDanhSachDichVu.ClientID %>').value = JSON.stringify(serviceArray);

            // Cập nhật Tổng tiền
            let total = totalSeatPrice + totalServicePrice;
            document.getElementById('total-price-display').innerText = new Intl.NumberFormat('vi-VN').format(total) + "₫";
        }

        // 4. Validate trước khi submit
        function kiemTraDatVe() {
            if (selectedSeats.length === 0) {
                alert("Vui lòng chọn ít nhất 1 ghế trước khi thanh toán!");
                return false;
            }
            return true;
        }
    </script>
</asp:Content>