# Logic Màn hình Đọc bài viết (Article Detail)

## Mục tiêu
Cung cấp trải nghiệm đọc văn bản tối ưu, không phân tâm (minimalist design) với khả năng tương tác (Lưu, Chia sẻ, Tùy chỉnh font chữ).

## Kiến trúc & State Management
- Màn hình này hiện tại là một Stateless Widget (`ArticleDetailScreen`) nhận toàn bộ dữ liệu bài viết (`article: Map<String, dynamic>`) thông qua tham số của GoRouter (`state.extra`).
- **Tương lai:** Sẽ cần một `article_detail_controller.dart` nếu bài viết yêu cầu tải thêm dữ liệu (như nội dung đầy đủ từ ID) thay vì nhận sẵn toàn bộ object từ màn hình Home.

## Phân rã Component (UI)
1. **`SliverAppBar` (Cover Image):**
   - Hình ảnh bìa của bài viết nằm trên cùng, có khả năng cuộn mượt mà và ghim (pinned) lại khi kéo xuống.
   - Chứa nút Back và nút Tùy chọn (More Options).
2. **`SliverToBoxAdapter` (Nội dung):**
   - **Header:** Category (dạng chip), Title to (`displayLarge`), và thông tin tác giả, thời gian.
   - **Body:** Nội dung văn bản hiển thị theo font `Work Sans` chuẩn `bodyLarge`, kích thước line-height 1.6 giúp dễ đọc. (Có đoạn code mô phỏng Drop Cap `first-letter` của HTML nhưng hiện tại đang dùng Text bình thường, có thể cải tiến bằng RichText sau).
3. **`Floating Bottom Navigation Bar`:**
   - Một thanh công cụ nổi bo tròn nằm ở dưới đáy màn hình (`FloatingActionButtonLocation.centerFloat`).
   - Chứa các công cụ: Favorite (Lưu), Comments, Share, và Định dạng (chỉnh sửa font/kích thước).

## Luồng hoạt động (Data Flow)
1. Người dùng nhấn vào `ArticleCard` hoặc `FeaturedArticleCard` ở màn hình Home.
2. Ứng dụng gọi `context.push('/article', extra: article)`.
3. GoRouter đọc `extra` và truyền `Map` vào `ArticleDetailScreen`.
4. Màn hình render nội dung của bài báo đó lên giao diện.

## Ghi chú & Technical Debt
- Nội dung HTML thực tế (nếu lấy từ API thật) sẽ có các thẻ `<p>, <h2>, <blockquote>`. Hiện tại Flutter chỉ đang render plain text. Sẽ cần tích hợp thư viện `flutter_html` để render đúng định dạng HTML.
- Nút Favorite chưa có logic kết nối với SQLite database (Phần việc của Giai đoạn 4).
