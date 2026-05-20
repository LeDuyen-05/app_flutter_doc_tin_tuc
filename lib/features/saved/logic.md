# Logic Màn hình Bài viết đã lưu (Saved Articles)

## Mục tiêu
Hiển thị danh sách các bài viết mà người dùng đã bấm lưu (Bookmarks) hoặc tải về (Downloaded) để đọc lại sau.

## Phân rã Component (UI)
1. **`AppBar`:** 
   - Có icon Menu (Hamburger) bên trái thay vì Icon Avatar như màn hình Explore.
   - Tiêu đề "Saved".
   - Icon Thông báo (Notifications) bên phải.
   
2. **`Segmented Tabs` (Bộ lọc danh mục):**
   - Hai nút: "Bookmarks" và "Downloaded".
   - Hiện tại Tab "Bookmarks" đang được set active mặc định bằng cách dùng đường viền dưới màu `primaryContainer`.

3. **`Article List` (`ListView.separated`):**
   - Hiển thị danh sách các thẻ bài báo ngang.
   - Mỗi thẻ (`_buildSavedArticleCard`) bao gồm:
     - Ảnh thu nhỏ hình vuông (`80x80`) bên trái.
     - Nội dung (Title 2 dòng, tên Tác giả/Nguồn, Icon trạng thái lưu trữ).
     - Nút Xóa (Thùng rác) ở cuối để bỏ lưu bài viết.

4. **`BottomNavigationBar`:**
   - Tab "Saved" (index = 2) được đánh dấu Active.

## Luồng hoạt động & Tương tác
- Điều hướng tương tự qua `context.go('/saved')` từ các tab dưới.
- Hiện tại danh sách các bài viết là dữ liệu tĩnh (`savedArticles`) tạo trực tiếp trong hàm build.

## Ghi chú & Technical Debt
- **Quản lý dữ liệu:** Trong Giai đoạn 4, ta sẽ cần tích hợp SQLite bằng thư viện `sqflite` để lưu thông tin bài viết vào bộ nhớ trong của thiết bị. Khi đó, danh sách này sẽ được fetch từ SQLite thông qua một Riverpod Provider.
- **Tính năng Xóa:** Nút thùng rác hiện tại chỉ gọi hàm rỗng. Sau này cần thêm logic hiển thị Dialog xác nhận và xóa khỏi Database.
- **Tính năng Downloaded:** Cần định nghĩa rõ "Downloaded" là lưu nội dung bài viết HTML vào local storage để đọc offline (Khác với Bookmarks chỉ lưu ID bài báo).
