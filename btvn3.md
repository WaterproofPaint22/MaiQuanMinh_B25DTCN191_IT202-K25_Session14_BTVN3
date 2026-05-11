1. Xác định dữ liệu và loại tham số
Đầu vào (in): * p_patient_id (int): Mã bệnh nhân.

p_medicine_id (int): Mã thuốc.

p_quantity (int): Số lượng cần cấp phát.

Đầu ra (out): * p_message (varchar): Biến chứa chuỗi thông báo trạng thái trả về cho màn hình của nhân viên.

2. Giải pháp và các bước thực hiện
Giải pháp: Đưa toàn bộ quy trình kiểm tra và cập nhật vào trong một Transaction. Sử dụng cấu trúc rẽ nhánh if...else để kiểm tra số lượng trước khi cho phép hệ thống trừ kho.

Các bước thực hiện logic:

1. Truy xuất giá tiền (price) và số lượng tồn kho hiện tại (stock) từ bảng medicines đưa vào biến tạm.

2. Bắt đầu giao dịch.

3. Kiểm tra chặn lỗi: Nếu số lượng yêu cầu (p_quantity) > tồn kho (stock), gán thông báo lỗi, lập tức gọi rollback để hủy giao dịch và kết thúc.

4. Xử lý hợp lệ: Nếu tồn kho đủ:
    - Chạy lệnh update bảng medicines để trừ kho.
    - Chạy lệnh update bảng patient_invoices để cộng thêm tiền (số lượng * đơn giá).
    - Gán thông báo thành công và gọi commit để lưu.