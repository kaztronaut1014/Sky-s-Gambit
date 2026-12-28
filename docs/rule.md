# QUY TẮC LÀM VIỆC & PHÁT TRIỂN DỰ ÁN (TEAM RULES)

> **Dự án:** Sky's Gambit — Ứng dụng Dự đoán Thời tiết & Môi trường (v1.0 Pilot TP.HCM)  
> **Tài liệu gốc:** `đặc-tả.md`  
> **Mục đích:** Mọi thành viên trong team (và cả AI khi hỗ trợ vibecode) **BẮT BUỘC** đọc và tuân thủ file này trước khi làm task.

---

## 1. Quy tắc Vàng (Nguyên tắc bất biến từ PRD)

### ✅ PHẢI LÀM (DO)
- **Backend / Database là nguồn sự thật duy nhất (Single Source of Truth):** Mọi phép tính số dư, trừ điểm, cộng thưởng, kiểm tra giờ khóa (`LOCKED`), hạn mức và kết quả thắng/thua đều phải xử lý ở Backend/Database.
- **Tách biệt rõ dữ liệu Dự báo (Forecast) và Quan trắc (Observation):**
  - `Forecast`: Chỉ dùng để tham khảo trong Research Brief và đề xuất tỷ lệ thưởng (odds).
  - `Observation`: Nguồn duy nhất để chốt thắng/thua/hủy (`SETTLED` / `VOID`).
- **Ghi rõ trạm đo / tọa độ & khung giờ (IANA Timezone):** Pilot tại TP.HCM, lưu thời gian chuẩn UTC kèm múi giờ `Asia/Ho_Chi_Minh`. Với PM2.5/AQI bắt buộc ghi rõ mã trạm đo, không được lấy 1 trạm đại diện cho cả thành phố.
- **Giao dịch điểm an toàn (ACID & Idempotency):** Mọi thay đổi số dư đều ghi vào sổ cái `point_ledger` kèm `idempotency_key` duy nhất. Một phiên chỉ được tất toán (`SETTLED` hoặc `VOID`) **duy nhất 1 lần**.
- **Lưu snapshot tại thời điểm đặt:** Khi người chơi bấm xác nhận, phải lưu lại đúng tỷ lệ (`odds`) và quy tắc (`MarketRule`) tại thời điểm đó.
- **Xử lý đủ trạng thái trên UI:** Mỗi màn hình gọi dữ liệu phải có đủ 4 trạng thái: *Loading*, *Success*, *Empty (không có dữ liệu)*, *Error (kèm nút Thử lại)*.
- **Khóa nút khi đang gửi request (Disable on Submit):** Tránh người dùng bấm xác nhận đặt điểm 2 lần liên tiếp.

### ❌ KHÔNG ĐƯỢC LÀM (DON'T)
- **Không** để Flutter client tự tính và ghi thẳng số dư điểm, kết quả thắng/thua hoặc tỷ lệ thưởng vào database.
- **Không** cho phép số dư điểm âm.
- **Không** làm tính năng nạp tiền thật, rút/quy đổi điểm ra tiền/quà, mua bán hoặc chuyển điểm giữa người dùng.
- **Không** dùng **LLM** để tự động quyết định kết quả thắng/thua của phiên dự đoán.
- **Không** tự ý đổi sang nguồn dữ liệu quan trắc khác khi phiên đang `OPEN` (nếu nguồn lỗi phải hủy `VOID` và hoàn 100% điểm).
- **Không** commit API Key, Service Role Key, LLM Key hoặc file `.env` lên Git. Tuyệt đối không nhúng secret key vào mã nguồn Flutter.
- **Không** yêu cầu quyền GPS chính xác của thiết bị (cho người dùng tự chọn khu vực/quận ở TP.HCM).
- **Không** ép người dùng xem quảng cáo hay đặt hết điểm mới được dùng tính năng cơ bản.

---

## 2. Quy tắc Git & Làm việc nhóm (4 người)

### Nhánh (Branching)
- **CẤM push/commit trực tiếp vào `main`.**
- Mọi task phải tạo nhánh riêng từ `main` mới nhất:
  - Tính năng mới: `feat/<tên-ngắn>` (ví dụ: `feat/home-ui`, `feat/wallet-screen`, `feat/open-meteo-worker`)
  - Sửa lỗi: `fix/<tên-lỗi>` (ví dụ: `fix/countdown-timezone`)
  - Tài liệu / UI asset: `docs/<tên>` hoặc `chore/<tên>`
- Trước khi tạo Pull Request (PR): chạy `flutter analyze` và đảm bảo app vẫn build/chạy được không báo lỗi đỏ.
- **Leader review và duyệt PR** trước khi merge vào `main`.

### Commit message
Viết ngắn gọn, rõ việc (tiếng Việt hoặc tiếng Anh đều được, miễn nhất quán):
- `feat: thêm màn hình chi tiết phiên dự đoán`
- `fix: sửa lỗi bấm xác nhận đặt điểm 2 lần`
- `docs: cập nhật danh sách trạm đo TP.HCM`

### Tránh conflict code
- Mỗi người chỉ sửa file trong phạm vi task được giao.
- Muốn sửa file dùng chung (`main.dart`, routes, models chung, `pubspec.yaml`) phải báo trước trên nhóm để tránh đụng hàng.
- Mỗi màn hình tách thành 1 file riêng, widget tái sử dụng đưa vào `widgets/` — **không nhồi 1.000 dòng vào 1 file**.

---

## 3. Quy tắc Vibecode an toàn (Khi dùng AI hỗ trợ)

1. **Dán đúng ngữ cảnh:** Khi nhờ AI viết code, luôn đưa kèm đoạn liên quan của `đặc-tả.md` và `rule.md` để AI không tự bịa kiến trúc hay thêm thư viện thừa.
2. **Hiểu rồi mới commit:** Không copy-paste code mà chính bạn không giải thích được nó làm gì (thầy/cô hỏi vấn đáp sẽ lộ ngay).
3. **Không cài package bừa bãi:** Trước khi thêm package mới vào `pubspec.yaml`, hỏi Leader trước.
4. **Không sửa lan man:** Chỉ bảo AI sửa đúng file/chức năng của task hiện tại, không cho AI tự refactor cả project.
5. **Tự test lại trước khi tạo PR:** Test cả trường hợp bình thường lẫn trường hợp lỗi (mạng chậm, dữ liệu rỗng, nhập số âm, quá hạn khóa phiên, hết điểm).

---

## 4. Quy ước Kỹ thuật Cơ bản (Flutter & Dữ liệu)

- **Đặt tên:**
  - File/folder: `snake_case` (vd: `market_detail_screen.dart`).
  - Class/Widget/Enum: `PascalCase` (vd: `MarketDetailScreen`).
  - Biến/hàm: `camelCase` (vd: `lockTime`, `placePrediction`).
- **Tổ chức thư mục gợi ý trong `lib/`:**
  - `models/`: Định nghĩa dữ liệu (`Market`, `Prediction`, `PointLedgerItem`, ...).
  - `services/` (hoặc `repositories/`): Gọi API / Backend / mock data.
  - `providers/`: Quản lý trạng thái (State Management).
  - `screens/`: Từng màn hình chính.
  - `widgets/`: Component dùng chung (card phiên, badge trạng thái, countdown...).
  - `theme/`: Màu sắc, typography, spacing thống nhất cho cả app.
- **Vòng đời trạng thái `Market` phải dùng đúng tên chuẩn:**
  `DRAFT` → `REVIEW` → `OPEN` → `LOCKED` → `RESOLVING` → `SETTLED`  
  Nhánh phụ: `REJECTED`, `VOID`.
- **Công thức hiển thị điểm thưởng:**
  `Tổng điểm nhận về = Điểm đặt × Tỷ lệ thưởng (đã bao gồm điểm gốc)`  
  Ví dụ: Đặt `100` điểm ở `2.4×` → Thắng nhận `240` điểm (lãi ròng `140`).

---

## 5. Phạm vi Demo v0.1 (Tránh làm lan man)

- **Tập trung làm trước:** Khu vực TP.HCM (mưa & nhiệt độ từ Open-Meteo), đăng nhập, xem phiên & hồ sơ nghiên cứu, đặt điểm an toàn, ví điểm & lịch sử sổ cái, chốt kết quả (`SETTLED`/`VOID`) & giải thích, màn hình Admin mini để demo.
- **Làm sau (khi Demo v0.1 đã chạy ổn):** AdMob SSV thật (tạm dùng nút giả lập có giới hạn lượt/ngày), OpenAQ PM2.5, LLM tạo đề xuất odds & giải thích, Thông báo đẩy FCM, Web công khai SEO (HTML tĩnh).

---

## 6. Định nghĩa "Xong task" (Definition of Done cho từng PR)

Một task chỉ được coi là xong khi:
- [ ] Giao diện/chức năng bám đúng `đặc-tả.md` và layout đã chốt.
- [ ] Không vi phạm mục **KHÔNG ĐƯỢC LÀM** ở trên.
- [ ] Không còn lỗi đỏ (`flutter analyze` sạch), không để `print()` rác bừa bãi.
- [ ] Đã tự test trên máy ảo hoặc điện thoại thật (kể cả state rỗng/lỗi).
- [ ] Đã tạo PR kèm ảnh chụp màn hình (nếu là UI) hoặc mô tả cách test (nếu là BE).
