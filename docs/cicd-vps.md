# CI/CD cho SmashHub

Backend dùng repo DO_AN. Frontend dùng repo Complete-SmashHub-E-commerce-Platform.
Đưa Dockerfile, workflow và các thay đổi nguồn đã duyệt lên đúng repo trước khi chạy CI.
Mỗi lần push lên main hoặc master, workflow xuất bản image linux/amd64 gắn tag SHA đầy đủ.
Pull request chỉ kiểm tra code và build.

## Thiết lập một lần

1. Trong repo backend, tạo environment `production` và giới hạn nhánh triển khai
   về nhánh phát hành. Bật yêu cầu duyệt nếu gói GitHub hỗ trợ.
2. Đặt biến `VPS_HOST` và `VPS_USER`. Cấu hình hiện tại triển khai qua root,
   vì Compose và file cấu hình đang nằm trong /root. Dùng khóa CI riêng.
   Đặt khóa riêng vào secret `VPS_SSH_KEY` và dòng known_hosts đã xác minh
   vào secret `VPS_KNOWN_HOSTS`. Không dùng khóa đã tạo để hỗ trợ phiên chat.
3. Trên VPS, đăng nhập GHCR bằng thông tin có quyền đọc cả hai package.
   Với package private, dùng token có scope read:packages và quyền package phù hợp.
   Nhập token qua stdin, tránh lưu token trong lịch sử lệnh.
4. Nếu dùng Google Login, đặt biến `GOOGLE_CLIENT_ID` ở repo frontend trước khi build.
5. Backend mặc định dùng profile `dev` nếu không chỉ định. Trên VPS, đặt
   `SPRING_PROFILES_ACTIVE=prod` trong `/root/.env.vps` (hoặc đồng bộ `compose.vps.yaml`)
   để kích hoạt `application-prod.yaml`.

## Triển khai

Frontend production dùng workflow **Deploy frontend to SmashHub** trong repo
frontend. Chọn nhánh `main` và nhập SHA của image đã được CI xuất bản. Workflow
dùng khóa giới hạn chạy `scripts/ci-frontend-vps.sh` trên VPS, còn quyền kéo
image đến từ token ngắn hạn của job. Đặt `GOOGLE_CLIENT_ID` ở Repository
Variables để build giữ được Google Login.

Luồng backend dùng workflow **Deploy SmashHub** trong repo backend sau khi
cấu hình quyền triển khai riêng. Sau lần deploy đầu,
dùng cả `-f compose.vps.yaml -f compose.images.yaml` khi quản lý stack thủ công.

Workflow kéo image trước khi cập nhật, kiểm tra HTTPS và API danh mục rồi thử
khôi phục image trước nếu kiểm tra thất bại. MySQL và Redis không bị tạo lại.
Quay lại image không hoàn tác migration. Sao lưu và kiểm tra tương thích migration
trước khi triển khai backend lên production.
