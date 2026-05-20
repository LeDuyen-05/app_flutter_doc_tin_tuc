# Lịch sử chỉnh sửa - Màn hình Home

## 26/04/2026 - Khởi tạo Màn hình Home
- **Nội dung công việc:**
  - Chuyển đổi giao diện `home.html` sang Flutter.
  - Tạo `HomeScreen` (`screens/home_screen.dart`).
  - Tách các Widget tái sử dụng: `FeaturedArticleCard` và `ArticleCard`.
  - Tích hợp Riverpod (`home_controller.dart`) để lấy dữ liệu từ `MockData`.
  - Khắc phục lỗi tương thích phiên bản của Riverpod Generator bằng cách hạ cấp các thư viện `flutter_riverpod`, `riverpod_annotation`, `riverpod_generator` về phiên bản ổn định (Stable v2.x).
