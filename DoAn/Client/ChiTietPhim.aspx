<%@ Page Language="C#" MasterPageFile="~/Client/Site.Master" AutoEventWireup="true" CodeBehind="ChiTietPhim.aspx.cs" Inherits="DoAn.Client.ChiTietPhim" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">

    <style>
        body {
            background: #f1f1f1;
        }

        .poster-img {
            height: 560px;
            object-fit: cover;
            width: 100%;
        }

        .movie-card {
            transition: 0.3s;
            overflow: hidden;
        }

            .movie-card:hover {
                transform: translateY(-5px);
            }

            .movie-card img {
                height: 420px;
                object-fit: cover;
            }
    </style>

</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">

    <!-- TRAILER -->
    <div class="position-relative">

        <iframe class="w-100" height="500" src="https://www.youtube.com/embed/W_0AMP9yO1w"
            title="YouTube video player" frameborder="0"
            allow="accelerometer; autoplay; clipboard-write; encrypted-media; gyroscope; picture-in-picture" allowfullscreen></iframe>
    </div>

    <!-- CHI TIET PHIM -->
    <div class="container py-5">
        <div class="row g-4">
            <!-- POSTER -->
            <div class="col-lg-4">
                <img src="https://image-worker.momocdn.net/img/77210013985876184-lm81.png?size=M&referer=cinema.momocdn.net"
                    class="img-fluid rounded shadow poster-img" />

                <button class="btn btn-warning fw-bold w-100 mt-3 py-3">Mua Vé </button>
            </div>

            <!-- THONG TIN -->
            <div class="col-lg-8">
                <h1 class="fw-bold mb-3">Lật Mặt 8: Vòng Tay Nắng </h1>

                <div class="mb-4">
                    <span class="badge bg-primary rounded-pill px-3 py-2">Tâm lý </span>

                    <span class="badge bg-primary rounded-pill px-3 py-2">Hành động
                    </span>

                    <span class="badge bg-primary rounded-pill px-3 py-2">Gia đình
                    </span>

                </div>

                <div class="row g-4">

                    <!-- CHI TIET -->
                    <div class="col-md-6">

                        <h2 class="fw-bold mb-3">Thông tin chi tiết
                        </h2>

                        <div class="card shadow-sm">

                            <div class="card-body">

                                <div class="d-flex justify-content-between border-bottom py-2">

                                    <b>Đạo diễn:</b>
                                    <span>Lý Hải</span>

                                </div>

                                <div class="d-flex justify-content-between border-bottom py-2">

                                    <b>Quốc gia:</b>
                                    <span>Việt Nam</span>

                                </div>

                                <div class="d-flex justify-content-between border-bottom py-2">

                                    <b>Ngày phát hành:</b>
                                    <span>2025-04-25</span>

                                </div>

                                <div class="d-flex justify-content-between border-bottom py-2">

                                    <b>Ngôn ngữ:</b>
                                    <span>Tiếng Việt</span>

                                </div>

                                <div class="d-flex justify-content-between py-2">

                                    <b>Thời lượng:</b>
                                    <span>120 phút</span>

                                </div>

                            </div>

                        </div>

                    </div>

                    <!-- DIEN VIEN -->
                    <div class="col-md-6">

                        <h2 class="fw-bold mb-3">Diễn viên chính
                        </h2>

                        <div class="card shadow-sm mb-4">

                            <div class="card-body">
                                Quốc Cường; Huy Khánh; Trần Kim Hải; Trúc Anh

                           
                            </div>

                        </div>

                        <h2 class="fw-bold mb-3">Nhà sản xuất
                        </h2>

                        <div class="card shadow-sm">

                            <div class="card-body">
                                Hãng phim Lý Hải Production

                           
                            </div>

                        </div>

                    </div>

                </div>

                <!-- NOI DUNG -->
                <div class="mt-5">

                    <h2 class="fw-bold mb-3">Nội dung phim
                    </h2>

                    <div class="card shadow-sm">

                        <div class="card-body">

                            <p class="mb-0">
                                Lật Mặt 8: Vòng Tay Nắng kể về sự khác biệt quan điểm giữa ba thế hệ ông bà cha mẹ con cháu. 
                                Ai cũng đứng ở góc nhìn của mình nhưng đứng trước hoài bão của tuổi trẻ, cuối cùng thì ai sẽ là người phải nghe theo người còn lại?

                           
                            </p>

                        </div>

                    </div>

                </div>

            </div>

        </div>

        <!-- BINH LUAN -->
        <div class="row mt-5 g-4">

            <!-- COMMENT -->
            <div class="col-lg-8">

                <div class="card shadow-sm">

                    <div class="card-body">

                        <h3 class="fw-bold mb-4">Bình Luận
                        </h3>

                        <div class="d-flex gap-2 mb-4">

                            <img src="https://i.pravatar.cc/50"
                                class="rounded-circle"
                                width="45"
                                height="45" />

                            <asp:TextBox ID="txtBinhLuan"
                                runat="server"
                                CssClass="form-control"
                                placeholder="Viết bình luận của bạn...">
                            </asp:TextBox>

                            <asp:Button ID="btnGui"
                                runat="server"
                                Text="Gửi"
                                CssClass="btn btn-danger" />

                        </div>

                        <!-- COMMENT ITEM -->
                        <div class="d-flex gap-3">

                            <img src="https://png.pngtree.com/png-vector/20201223/ourlarge/pngtree-cute-cartoon-hand-drawn-cow-animal-avatar-vector-png-image_2591528.jpg"
                                class="rounded-circle"
                                width="50"
                                height="50" />

                            <div>

                                <div class="d-flex align-items-center gap-3">

                                    <h6 class="fw-bold mb-0">Nguyễn Văn A
                                    </h6>

                                    <small class="text-muted">20/12/2025
                                    </small>

                                </div>

                                <p class="text-muted mb-0">
                                    Lorem ipsum dolor sit amet consectetur adipisicing elit.

                               
                                </p>

                            </div>

                        </div>

                    </div>

                </div>

            </div>

            <!-- DANH GIA -->
            <div class="col-lg-4">

                <div class="card shadow-sm">

                    <div class="card-body">

                        <h3 class="fw-bold mb-4">Đánh Giá Phim
                        </h3>

                        <div class="d-flex align-items-center gap-3 mb-4">

                            <div>

                                <h2 class="text-success fw-bold mb-0">4.2
                                </h2>

                                <small class="text-muted">/5 (DZCinema)
                                </small>

                            </div>

                            <div class="flex-grow-1">

                                <div class="progress"
                                    style="height: 10px;">

                                    <div class="progress-bar bg-success"
                                        style="width: 84%;">
                                    </div>

                                </div>

                                <small class="text-muted">Dựa trên 567 đánh giá
                                </small>

                            </div>

                        </div>

                        <asp:DropDownList ID="ddlDiem"
                            runat="server"
                            CssClass="form-select mb-3">

                            <asp:ListItem>
                                Chọn điểm số
                            </asp:ListItem>

                            <asp:ListItem>1</asp:ListItem>
                            <asp:ListItem>2</asp:ListItem>
                            <asp:ListItem>3</asp:ListItem>
                            <asp:ListItem>4</asp:ListItem>
                            <asp:ListItem>5</asp:ListItem>

                        </asp:DropDownList>

                        <asp:TextBox ID="txtDanhGia"
                            runat="server"
                            CssClass="form-control mb-3"
                            TextMode="MultiLine"
                            Rows="3"
                            placeholder="Viết đánh giá của bạn...">
                        </asp:TextBox>

                        <asp:Button ID="btnDanhGia"
                            runat="server"
                            Text="Gửi đánh giá"
                            CssClass="btn btn-success fw-bold w-100" />

                    </div>

                </div>

            </div>

        </div>

        <!-- PHIM KHAC -->
        <div class="card shadow-sm mt-4">

            <div class="card-body">

                <h3 class="fw-bold mb-4">Các phim đang chiếu khác
                </h3>

                <div class="row">

                    <div class="col-lg-3 col-md-6 mb-4">

                        <div class="card movie-card h-100">

                            <img src="https://cdn.galaxycine.vn/media/2025/3/5/suat-chieu-dac-biet_1741169018977.jpg"
                                class="card-img-top" />

                        </div>

                    </div>

                    <div class="col-lg-3 col-md-6 mb-4">

                        <div class="card movie-card h-100">

                            <img src="https://cdn.galaxycine.vn/media/2025/4/18/tham-tu-kien_1744969777770.jpg"
                                class="card-img-top" />

                        </div>

                    </div>

                    <div class="col-lg-3 col-md-6 mb-4">

                        <div class="card movie-card h-100">

                            <img src="https://cdn.galaxycine.vn/media/2025/4/11/yadang-ba-mat-lat-keo_1744348264377.jpg"
                                class="card-img-top" />

                        </div>

                    </div>

                    <div class="col-lg-3 col-md-6 mb-4">

                        <div class="card movie-card h-100">

                            <img src="https://cdn.galaxycine.vn/media/2025/4/24/thunderbolts_1745488657508.jpg"
                                class="card-img-top" />

                        </div>

                    </div>

                </div>

            </div>

        </div>

    </div>

</asp:Content>
