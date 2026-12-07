# 🥭 Vườn Xoài Chú Bảy — Chạy Chó Mực (Game Live TikTok Việt)

Vườn Xoài Chú Bảy — Chạy Chó Mực là một tựa game tương tác livestream dọc (tỷ lệ 9:16) được VozWiki (vozwiki.com) chia sẻ, lấy cảm hứng từ ký ức tuổi thơ đi hái trộm xoài đầy vui nhộn tại Việt Nam. Trò chơi biến khung chat TikTok LIVE thành một sân vườn sôi động, nơi chính người xem sẽ hóa thân thành nhân vật để tương tác trực tiếp cùng streamer.

## Điểm nổi bật của trò chơi

• Hóa thân trực tiếp cho khán giả: Hỗ trợ từ 30 đến 60 người xem xuất hiện cùng lúc trên màn hình dưới dạng nhân vật chibi kèm tên riêng và bong bóng thoại hiển thị bình luận.
• Lối chơi tuổi thơ gần gũi: Người xem có thể gõ các lệnh đơn giản như ném (ném dép tổ ong rung xoài), gạt (gạt giò cướp xoài của nhau), chạy (mang xoài về giỏ an toàn) hoặc la để gọi Chú Bảy và Chó Mực ra rượt đuổi cả sân.
• Hệ thống quà tặng tạo đột biến: Các món quà trên TikTok như Hoa Hồng, Trà Sữa, Đèn Lồng hay Rồng sẽ kích hoạt loạt hiệu ứng kịch tính như trang bị Nón Lá VIP, thả Chó Mực mắt lửa rượt Top 1, tạo mưa xoài hoàng kim hoặc hóa thân thành "Đại Gia Mua Đứt Vườn" cưỡi xe đạp điện Neon.
• Tích hợp AI và tối ưu livestream: Tích hợp sẵn giọng đọc AI tiếng Việt tự nhiên để tăng độ hài hước và dễ dàng nhúng vào OBS hoặc TikTok LIVE Studio thông qua Browser Source.
• Dễ dàng tự vận hành: Hỗ trợ chạy trực tiếp trên máy tính cá nhân hoặc triển khai nhanh lên Ubuntu VPS chỉ với một lệnh thông qua Docker Compose.
Đây là một trong những dự án thuộc chuyên mục game-livestream tiêu biểu trên VozWiki, giúp các nhà sáng tạo nội dung tăng mạnh tỷ lệ giữ chân người xem và khuyến khích tương tác tự nhiên trên sóng trực tiếp.
## Cách chơi trên Live
- **Comment bất kỳ**: Nhân vật chibi mang tên người xem nhảy vào vườn và hiện bong bóng thoại trên đầu.
- **Lệnh tương tác nhanh**:
  - `ném` / `dép` / `1`: Ném dép tổ ong lên cây rung rụng xoài.
  - `gạt` / `gạt @tên` / `2`: Gạt giò đối thủ té sấp mặt làm rơi hết xoài đang ôm.
  - `chạy` / `cất` / `3`: Chạy tốc biến về hàng rào tre cất giỏ an toàn.
  - `la` / `mách` / `4`: Hét **"CHÚ BẢY ƠI!"** tăng mạnh Độ Ồn để gọi Chú Bảy & Chó Mực lao ra rượt cả sân.
- **Quà tặng**:
  - 🌹 **1 xu (Hoa Hồng)**: Phóng Dép Khóa Mục Tiêu trả đũa + rụng xoài.
  - 🎵 **5 xu (TikTok / Tim)**: Lên skin **Nón Lá + Kính Râm VIP** + khiên chống gạt.
  - 🧋 **30 xu (Trà Sữa / Donut)**: Gọi **Chó Mực mắt lửa rượt riêng Top 1** + rụng **Xoài Hoàng Kim (+500đ)**.
  - 🏮 **100 xu (Đèn Lồng / Tim Tay)**: Mở toang cổng thả **3 Chó Mực + Chú Bảy**, tặng người gửi khiên vàng & mưa 20 quả xoài.
  - 🐉 **500+ xu (Rồng / Sư Tử / Vũ Trụ)**: **Đại Gia Mua Đứt Vườn** — pháo hoa phủ trời, Chú Bảy cúi chào, cưỡi **Xe Đạp Điện Neon**.

## Chạy nhanh trên máy cá nhân / OBS
```sh
npm install
node server.mjs
```
- Mở trình duyệt: `http://localhost:3000`
- Đưa vào **OBS / TikTok LIVE Studio** (Browser Source `540x960` hoặc `1080x1920`): `http://localhost:3000/?obs=1`
- Nhập `@ten_kenh_tiktok` ngay trên bảng điều khiển bên phải rồi bấm **Kết nối**.

## Deploy lên Ubuntu VPS (1 lệnh)
### Cách 1: Docker Compose (Khuyên dùng — hỗ trợ Dokploy / Portainer)
```sh
docker compose up -d --build
```
Hoặc chạy script tự động trên Ubuntu VPS:
```sh
chmod +x deploy/setup-ubuntu.sh
./deploy/setup-ubuntu.sh
```
Mở port `3000` (hoặc dùng `deploy/Caddyfile` để tự cấp HTTPS + WSS qua domain riêng).
