---
name: fnb-kitchen-prep-waste-control
description: >-
  Kích hoạt khi: Đổi nhà cung cấp thịt, cá, hải sản, rau củ mới hoặc chuyển sang loại nguyên liệu có kích cỡ/quy cách khác. Thiết lập quy trình thực hiện Yield Test (kiểm tra tỷ lệ thu hồi thực tế) cho nguyên liệu tươi sống, chuẩn hóa bảng định mức sơ chế (Prep List) theo dự báo bán hàng và xây dựng nhật ký hủy hàng (Waste Log) để kéo giảm thất thoát bếp. Đầu ra: Biểu mẫu kết quả Yield Test chuẩn cho top 20 nguyên liệu chi phí cao nhất của bếp.
---

# Kiểm soát định mức sơ chế (Yield Test) và giảm tỷ lệ hủy đồ ăn

> **Nhóm chuyên môn:** F&B, Nhà hàng, Khách sạn & Du lịch | **Repository:** `vbc-official/fnb-kitchen-prep-waste-control`

## 1. Khi nào kích hoạt
- Đổi nhà cung cấp thịt, cá, hải sản, rau củ mới hoặc chuyển sang loại nguyên liệu có kích cỡ/quy cách khác.
- Tỷ lệ hủy thực phẩm hư hỏng, hết hạn hoặc nấu sai món tại bếp vượt ngưỡng cho phép (> 2% doanh thu).
- Bếp thường xuyên bị tình trạng đầu ca sơ chế quá nhiều gây dư thừa cuối ngày hoặc thiếu hàng vào giờ cao điểm.

## 2. Căn cứ pháp lý & Chuẩn nghiệp vụ
- Kỹ thuật Butcher's Yield Test và Cooking Loss Test trong quản trị bếp chuyên nghiệp.
- Nguyên tắc quản lý tồn kho nhập trước - xuất trước (FIFO) và hết hạn trước - xuất trước (FEFO).
- Quy trình kiểm soát sản xuất bếp (PAR Level & Prep Sheet Planning) theo dự báo doanh thu.

## 3. Dữ liệu đầu vào cần thu thập
| Thông tin cần có | Mô tả & Yêu cầu cụ thể |
| :--- | :--- |
| **Danh mục nguyên liệu tươi sống** | Các mặt hàng có hao hụt cao như thịt bò, heo, gà, cá nguyên con, tôm, mực, rau củ quả. |
| **Dữ liệu bán hàng theo ngày/tuần** | Sản lượng tiêu thụ bình quân của các món trong 4 tuần gần nhất (tách ngày thường và cuối tuần). |
| **Quy trình bảo quản hiện tại** | Thời hạn sử dụng nội bộ (Shelf-life) sau khi rã đông hoặc sơ chế, nhiệt độ kho mát/đông. |
| **Lịch sử hủy hàng gần nhất** | Ghi nhận các nguyên nhân hủy hàng hiện có (hỏng, quá hạn, cháy khét, khách trả món). |

## 4. Quy trình thực hiện từng bước
### Bước 1: Thực hiện Yield Test thực tế cho các nguyên liệu trọng yếu
  - Cân trọng lượng mua vào ban đầu (AP Weight), tiến hành sơ chế theo đúng chuẩn của nhà hàng rồi cân riêng từng phần: phần thịt chính dùng được (EP Weight), phần phụ phẩm tận dụng được (xương nấu nước dùng, thịt vụn làm nhân) và phần bỏ đi không dùng được.
  - Lặp lại test tối thiểu 3 lần trên các lô hàng khác nhau để lấy tỷ lệ thu hồi (Yield %) trung bình và cập nhật vào phần mềm tính giá vốn.

### Bước 2: Thiết lập bảng định mức tồn chuẩn (PAR Level) và Phiếu sơ chế (Prep List)
  - Xác định lượng tồn tối thiểu (PAR Level) cho từng bán thành phẩm vào đầu ca dựa trên dự báo số khách ngày thường và cuối tuần.
  - Yêu cầu bếp trưởng lập Prep List vào cuối ca tối hôm trước hoặc đầu ca sáng, chỉ sơ chế đủ lượng cần dùng trong 24-48 giờ để giữ độ tươi và giảm hàng tồn.

### Bước 3: Áp dụng kỷ luật dán nhãn Date và luân chuyển FIFO/FEFO
  - Quy định bắt buộc dán nhãn ghi rõ Tên nguyên liệu, Ngày sơ chế, Hạn sử dụng (Use-by Date) và Tên người sơ chế trên mọi hộp bảo quản.
  - Sắp xếp kho theo nguyên tắc FIFO (mới để sau/dưới, cũ để trước/trên) và kiểm tra hạn sử dụng đầu mỗi ca làm việc.

### Bước 4: Triển khai Nhật ký hủy hàng (Waste Log) bắt buộc ghi nhận
  - Đặt bảng Waste Log tại khu vực bếp và quầy bar; mọi món ăn nấu hỏng, thực phẩm hết hạn hoặc bị khách trả lại đều phải cân/đếm và ghi lý do trước khi bỏ vào thùng rác.
  - Phân loại mã lỗi hủy hàng (Lỗi nhà cung cấp, Lỗi bảo quản, Lỗi chế biến, Lỗi order của phục vụ) để quy trách nhiệm chính xác.

### Bước 5: Tái chế sáng tạo phụ phẩm và họp rà soát tuần
  - Thiết kế các món tận dụng phần cắt tỉa đạt chuẩn vệ sinh (ví dụ: đầu cá/xương nấu nước dùng, thịt vụn làm món nhân viên hoặc món đặc biệt trong ngày).
  - Tổng hợp giá trị tiền hủy hàng hằng tuần so với doanh thu; nếu vượt ngưỡng 1.5-2% phải điều chỉnh lại PAR Level hoặc đào tạo lại thao tác bếp.

## 5. Công thức & Quy tắc kiểm soát
- Tỷ lệ thu hồi (Yield %) = (Trọng lượng sử dụng được EP / Trọng lượng mua ban đầu AP) x 100%.
- Tỷ lệ hao hụt (Waste %) = (Trọng lượng hao hụt / Trọng lượng mua ban đầu AP) x 100% = 100% - Yield %.
- Tỷ lệ hủy đồ ăn (Food Waste Rate %) = (Tổng giá trị hàng hủy trong kỳ / Tổng doanh thu F&B) x 100% (mục tiêu chuẩn ngành <= 1.5% - 2.0%).
- Lượng cần sơ chế (Prep Qty) = Mức PAR chuẩn ngày hôm nay - Lượng tồn đạt chuẩn còn lại từ hôm trước.

## 6. Lỗi thường gặp & Checklist nghiệm thu
### Lỗi thực tế cần tránh
- [!] Nhân viên bếp sợ bị trừ lương nên lén vứt đồ hỏng mà không ghi vào Waste Log, khiến quản lý không bao giờ biết nguyên nhân thất thoát thật.
- [!] Đánh giá nhà cung cấp chỉ dựa vào giá mua trên kg mà không làm Yield Test (ví dụ: cá rẻ hơn 10% nhưng tỷ lệ đầu xương/mạ băng cao hơn làm giá thành EP đắt hơn 15%).
- [!] Sơ chế một lần cho cả tuần đối với các nguyên liệu nhanh xuống chất lượng, dẫn đến hao nước, đổi màu và phải hủy bỏ hàng loạt.

### Checklist đầu ra bắt buộc
- [ ] Biểu mẫu kết quả Yield Test chuẩn cho top 20 nguyên liệu chi phí cao nhất của bếp.
- [ ] Bảng định mức PAR Level và Mẫu phiếu sơ chế hằng ngày (Daily Prep Sheet).
- [ ] Biểu mẫu Nhật ký hủy hàng (Waste Log) phân loại theo 4 nhóm nguyên nhân.
- [ ] Bộ nhãn dán kiểm soát hạn sử dụng (Day-dot / Shelf-life Labels) và quy định lưu kho FIFO.
