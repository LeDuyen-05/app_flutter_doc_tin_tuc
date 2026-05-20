# Lịch sử chỉnh sửa - Màn hình Article Detail

## 27/04/2026 - Dựng giao diện Article Detail
- **Nội dung công việc:**
  - Tạo `ArticleDetailScreen` (`screens/article_detail_screen.dart`) từ `template/article_reading.html`.
  - Cấu hình `CustomScrollView` với `SliverAppBar` cho hiệu ứng Header cuộn mượt mà.
  - Xây dựng thanh công cụ nổi (`Floating Bottom Navigation Bar`).
  - Thêm cấu hình `/article` vào `app_router.dart` bằng cơ chế truyền object qua `state.extra`.
  - Đấu nối sự kiện `onTap` trên `ArticleCard` và `FeaturedArticleCard` từ màn hình Home sang trang chi tiết bài báo.
