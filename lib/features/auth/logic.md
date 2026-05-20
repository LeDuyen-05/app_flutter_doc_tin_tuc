# Logic Tính năng Xác thực (Authentication)

## Mục tiêu
Quản lý việc đăng ký, đăng nhập và phiên làm việc (Session) của người dùng sử dụng SQLite làm cơ sở dữ liệu nội bộ.

## Phân rã Component

### 1. `LoginScreen`
- Giao diện dựa trên `login.html`.
- Cho phép người dùng nhập `Username` và `Password`.
- Sử dụng `AuthController` để thực hiện lệnh đăng nhập.
- Nếu thành công, chuyển hướng về trang chủ (`/`).
- Có liên kết chuyển sang trang Đăng ký (`/register`).

### 2. `RegisterScreen`
- Giao diện dựa trên `sign_up.html`.
- Cho phép người dùng nhập `Username`, `Email`, `Password` và `Confirm Password`.
- Kiểm tra tính hợp lệ cơ bản (mật khẩu khớp nhau, không bỏ trống).
- Sử dụng `AuthController` để lưu thông tin vào SQLite.
- Tự động đăng nhập sau khi đăng ký thành công.

### 3. `AuthController` (Riverpod StateNotifier)
- **Trạng thái (`AuthState`):** Lưu thông tin `UserModel? user`, `bool isLoading`, và `String? error`.
- **Hàm `_init()`:** Khi ứng dụng khởi động, kiểm tra bảng `session` trong SQLite để xem có người dùng nào đang đăng nhập không. Nếu có, cập nhật state để tự động vào App mà không cần đăng nhập lại.
- **Hàm `login(username, password)`:** Kiểm tra thông tin trong bảng `users`, nếu khớp thì tạo record trong bảng `session`.
- **Hàm `register(...)`:** Thêm user mới vào bảng `users`.
- **Hàm `logout()`:** Xóa record trong bảng `session`.

## Luồng hoạt động & Bảo mật (Routing)
- Sử dụng `routerProvider` (GoRouter) kết hợp với Riverpod để kiểm tra trạng thái đăng nhập.
- **Logic Redirect:**
  - Nếu `authState.user == null` (chưa đăng nhập) và người dùng không ở trang `/login` hoặc `/register` -> Chuyển hướng bắt buộc về `/login`.
  - Nếu đã đăng nhập thành công -> Không cho phép vào lại trang `/login` hay `/register` nữa.

## Ghi chú & Technical Debt
- **Mật khẩu:** Hiện tại đang lưu mật khẩu dạng Plain Text vào SQLite để phục vụ báo cáo nhanh. Sau này nên mã hóa (vd: dùng thư viện `crypto` để băm mật khẩu thành SHA-256) trước khi lưu.
- **Tính năng Social Login:** Nút "Continue with Google" hiện mới chỉ là giao diện (UI Placeholder), cần tích hợp `google_sign_in` nếu muốn chạy thật.
- **Validate:** Cần thêm các Regex để kiểm tra định dạng Email và độ mạnh của mật khẩu.
