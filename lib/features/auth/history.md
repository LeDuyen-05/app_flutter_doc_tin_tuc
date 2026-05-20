# Lịch sử chỉnh sửa - Tính năng Xác thực (Auth)

## 27/04/2026 - Xây dựng Giao diện & Logic
- **Nội dung công việc:**
  - Tạo `LoginScreen` dựa trên `login.html`, hỗ trợ nhập username/password và toggle ẩn hiện mật khẩu.
  - Tạo `RegisterScreen` dựa trên `sign_up.html` với đầy đủ các trường thông tin.
  - Xây dựng `AuthController` sử dụng Riverpod để quản lý trạng thái đăng nhập và kết nối với `UserRepository` (SQLite).
  - Refactor `app_router.dart` thành một Provider để hỗ trợ tính năng **Redirect**. Giờ đây nếu người dùng chưa đăng nhập, ứng dụng sẽ tự động chuyển hướng về trang Login.
  - Cập nhật `main.dart` để tương thích với hệ thống Router và Provider mới.
  - Kiểm tra startup session: Ứng dụng tự động khôi phục phiên đăng nhập nếu người dùng chưa Logout.
