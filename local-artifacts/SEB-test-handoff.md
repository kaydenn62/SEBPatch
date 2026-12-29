# Bàn giao phiên thử SEB

## Trạng thái

- Bài thử đã kết thúc; không còn cửa sổ SEB đang chạy. Dịch vụ `SafeExamBrowser.Service` vẫn hoạt động như một dịch vụ Windows.
- Máy này vẫn đang cài các file SEB đã sửa. Chưa khôi phục bản gốc.
- Nguồn `outputs/SEBPatch` ở nhánh cục bộ `fix/seb-config-kiosk`, có ba file sửa đổi chưa commit. Chưa đẩy lên kho Git nào.

## Điều đã xác minh

- Trong bài mô phỏng, người thử xác nhận phím Windows/Alt+Tab, copy–paste và chuột phải hoạt động sau khi sửa.
- Nhật ký SEB cục bộ ghi chế độ kiosk `None` trong phiên thử sau khi sửa.
- Không có quyền xem bảng điều khiển giám thị hoặc nhật ký máy chủ. Không thể kết luận liệu phía tổ chức có thấy, ghi hình hoặc cảnh báo những thao tác này hay không.

## Tệp và khôi phục

- Bản sao các file SEB gốc và hướng dẫn khôi phục: [SEBPatch-originals-2026-12-28](SEBPatch-originals-2026-12-28/INSTALL-STATUS.md).
- Thông tin bản build thử nghiệm: [SEBPatch-fixed-2026-12-28](SEBPatch-fixed-2026-12-28/INSTALL-STATUS.md).
- Trước khi dùng SEB cho một kỳ thi khác, đóng SEB và chạy script khôi phục trong thư mục bản gốc với quyền quản trị; sau đó kiểm tra hash theo `manifest.json`.

## Giới hạn của bản bàn giao

Tài liệu này ghi lại quan sát ở máy thí sinh. Nó không chứng minh khả năng tránh phát hiện và không thay thế báo cáo từ người quản trị bài thi.
