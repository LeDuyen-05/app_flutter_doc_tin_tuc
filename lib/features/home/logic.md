# Logic Màn hình Home (Trang chủ)

## Mục tiêu
Hiển thị danh sách các bài viết nổi bật và mới nhất cho người dùng. Đây là điểm chạm (touchpoint) đầu tiên khi người dùng mở ứng dụng.

## Kiến trúc & State Management
- **State Management:** Riverpod (`flutter_riverpod` + `riverpod_annotation`).
- **Controller:** `home_controller.dart` chứa `homeArticlesProvider`.
- **Dữ liệu hiện tại:** Đang sử dụng dữ liệu cứng (MockData) thông qua `MockData.articles`. Tương lai sẽ thay bằng việc fetch API từ `BaseApiService`.

## Phân rã Component (UI)
Giao diện được bóc tách từ file `template/home.html` sang các Widget độc lập để tái sử dụng:

1. **`HomeScreen` (`screens/home_screen.dart`):**
   - **AppBar:** Chứa tiêu đề "THE JOURNAL", Icon Menu và Avatar User. Thanh `TabBar` (For You, Trending, Latest) được gắn dưới bottom của AppBar.
   - **Body (`ListView`):** Cuộn dọc.
   - **BottomNavigationBar:** Điều hướng tĩnh (hiện tại chưa có logic chuyển trang cho thanh bottom).

2. **`FeaturedArticleCard` (`widgets/featured_article_card.dart`):**
   - **Chức năng:** Hiển thị bài viết quan trọng nhất (Top 1) với ảnh lớn tràn viền.
   - **UI:** Ảnh nền nằm dưới, phủ một lớp `LinearGradient` đen từ dưới lên để làm nổi bật text (Category, Title, Thời gian).

3. **`ArticleCard` (`widgets/article_card.dart`):**
   - **Chức năng:** Hiển thị các bài viết còn lại trong danh sách dạng thẻ ngang.
   - **UI:** Khung nội dung (Title, Tác giả, Thời gian) ở bên trái, Ảnh thu nhỏ (`100x100`) bo góc ở bên phải. Nút Bookmark nằm góc trên cùng bên phải của thẻ.

## Luồng hoạt động hiện tại (Data Flow)
1. Ứng dụng khởi động -> GoRouter điều hướng vào `/` (HomeScreen).
2. `HomeScreen` gọi `ref.watch(homeArticlesProvider)`.
3. `homeArticlesProvider` (trong `home_controller.dart`) trả về danh sách `MockData.articles`.
4. `HomeScreen` tách phần tử `first` đưa vào `FeaturedArticleCard`, các phần tử còn lại đưa vào `ListView.separated` chứa các `ArticleCard`.

## Ghi chú & Technical Debt
- Cần thay thế MockData bằng HTTP request thực tế.
- Khúc xử lý thời gian `publishedAt` hiện đang hiển thị text cứng "2 giờ trước". Sẽ cần thư viện `timeago` để parse datetime chuẩn xác.
- BottomNavigationBar đang nằm trong `HomeScreen`. Về sau cần tách ra một `Scaffold` tổng (vd: `MainLayout` hoặc dùng `StatefulShellRoute` của GoRouter) để giữ cố định thanh BottomNav khi chuyển tab.
