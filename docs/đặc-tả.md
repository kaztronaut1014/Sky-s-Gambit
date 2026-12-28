# ĐẶC TẢ YÊU CẦU SẢN PHẨM (PRD)

## Ứng dụng Dự đoán Thời tiết & Môi trường

| Thuộc tính | Chi tiết |
| :--- | :--- |
| **Phiên bản** | v1.0 (MVP) |
| **Nền tảng mục tiêu** | Android App (Chính), Web Công khai (Xem & Chia sẻ), Internal Admin Portal |
| **Mô hình vận hành** | Dự đoán tương tác sử dụng điểm ảo nội bộ (Free-to-Play / Không quy đổi tiền thật) |

---

## 1. Tổng quan & Tầm nhìn sản phẩm

### 1.1. Ý tưởng cốt lõi

Ứng dụng cung cấp các phiên dự đoán (Market) dựa trên dữ liệu thời tiết và chỉ số môi trường theo khung thời gian xác định. Ví dụ: *"Từ 14:00 đến 18:00 hôm nay, tổng lượng mưa quan trắc tại khu vực X có vượt 1 mm không?"*

Trước khi đưa ra dự đoán, người chơi được cung cấp hồ sơ dữ liệu nền tảng để nghiên cứu, phân tích xu hướng, sau đó chọn một phương án kết quả và đặt một lượng điểm ảo nhất định. Khi khung thời gian kết thúc, hệ thống đối soát với dữ liệu quan trắc thực tế từ các trạm đo chuẩn hóa:

* **Dự đoán chính xác:** Nhận điểm thưởng theo tỷ lệ (odds) đã khóa tại thời điểm đặt.
* **Dự đoán sai:** Mất toàn bộ số điểm đã đặt cho phiên đó.
* **Kèm lời giải thích:** Công bố minh bạch nguồn dữ liệu đối soát, phép tính tổng hợp và phân tích nguyên nhân kết quả.

### 1.2. Mục tiêu sản phẩm (v1.0)

* **Duy trì thói quen tương tác hằng ngày:** Cung cấp các phiên dự đoán mới mỗi ngày gắn liền với diễn biến thời tiết địa phương.
* **Thúc đẩy tư duy dựa trên dữ liệu:** Khuyến khích người dùng đọc biểu đồ, tìm hiểu chỉ số khí tượng – môi trường trước khi ra quyết định thay vì đoán ngẫu nhiên.
* **Đo lường năng lực phân tích cá nhân:** Giúp người dùng theo dõi độ chính xác dự đoán của bản thân theo từng chuyên đề (mưa, nhiệt độ, chất lượng không khí) và khu vực.
* **Xây dựng cơ chế rủi ro – phần thưởng an toàn:** Tạo cảm giác kịch tính thông qua hệ thống điểm ảo trong ứng dụng mà không phát sinh yếu tố cờ bạc hay giá trị tiền tệ thực.

### 1.3. Phạm vi loại trừ (Out of Scope — v1.0)

* Quy đổi điểm ảo thành tiền mặt, thẻ quà tặng, hiện vật hoặc dịch vụ bên ngoài ứng dụng.
* Mua bán điểm bằng tiền thật hoặc chuyển nhượng điểm giữa các tài khoản người dùng.
* Cho phép người dùng tự khởi tạo phiên dự đoán công khai.
* Mở các phiên dự đoán về tổng lượng phát thải khí nhà kính/ô nhiễm theo dạng *"hôm nay so với hôm qua"*.
* Cho phép thực hiện thao tác đặt điểm trực tiếp trên nền tảng Web.
* Sử dụng mô hình ngôn ngữ lớn (LLM) để tự động quyết định kết quả thắng/thua.

---

## 2. Nền tảng & Phân quyền người dùng

### 2.1. Kiến trúc đa nền tảng

* **Ứng dụng Android (Trải nghiệm chính):** Hỗ trợ đầy đủ vòng lặp chơi: duyệt phiên dự đoán, nghiên cứu dữ liệu, đặt điểm, quản lý ví điểm, xem kết quả đối soát, bảng xếp hạng và nhận thông báo đẩy.
* **Trang Web công khai (Xem & Chia sẻ):** Hiển thị trang chi tiết cho từng phiên dự đoán (câu hỏi, thời hạn, hồ sơ nghiên cứu, nguồn dữ liệu, tỷ lệ thưởng và kết quả). Không tích hợp ví điểm hay tính năng đặt điểm trong v1.0.
  * *Lưu ý kiến trúc Web:* Sử dụng Flutter Web cho các giao diện tương tác dạng ứng dụng; riêng các trang giới thiệu và nội dung chi tiết phiên dự đoán cần tối ưu hóa công cụ tìm kiếm (SEO) nên triển khai bằng trang HTML tĩnh độc lập nhằm đảm bảo khả năng lập chỉ mục tốt nhất.
* **Cổng Quản trị Nội bộ (Admin Portal):** Công cụ dành cho đội ngũ vận hành để khởi tạo/duyệt phiên dự đoán, cấu hình nguồn dữ liệu đối soát, kiểm duyệt tỷ lệ do LLM đề xuất, thiết lập hạn mức điểm và xử lý các sự cố dữ liệu.

### 2.2. Vai trò & Quyền hạn

| Vai trò | Phạm vi chức năng chính |
| :--- | :--- |
| **Người chơi (Player)** | Duyệt danh sách phiên dự đoán, đọc tài liệu nghiên cứu, đặt điểm, theo dõi lịch sử giao dịch điểm, xem phân tích kết quả và thống kê độ chính xác cá nhân. |
| **Quản trị viên (Admin)** | Khởi tạo/kiểm duyệt phiên dự đoán, chỉ định trạm đo và nguồn đối soát, rà soát tỷ lệ thưởng từ LLM, điều chỉnh cấu hình hệ thống và xử lý hoàn điểm khi nguồn dữ liệu gặp sự cố. |
| **Hệ thống (System)** | Thu thập dữ liệu tự động, khóa phiên đúng hạn, ghi nhận giao dịch điểm nguyên tử, đối soát kết quả theo quy tắc định sẵn và gửi thông báo theo lịch trình. |

---

## 3. Vòng lặp trải nghiệm cốt lõi (Core Gameplay Loop)

1. **Mở phiên mới (06:00 giờ địa phương):** Hệ thống công bố danh sách các phiên dự đoán trong ngày.
2. **Nghiên cứu thông tin:** Người chơi mở chi tiết phiên, đọc bối cảnh giải thích chỉ số, xem biểu đồ lịch sử và truy cập các nguồn tham khảo đính kèm.
3. **Lựa chọn phương án:** Người chơi chọn một kết quả (ví dụ: *"Có mưa"* hoặc *"Không mưa"*).
4. **Thiết lập mức điểm:** Người chơi chọn số điểm muốn đặt; giao diện hiển thị tức thì tổng số điểm sẽ nhận được nếu dự đoán đúng.
5. **Xác nhận trước giờ khóa:** Người chơi xác nhận lựa chọn trước thời điểm khóa phiên (`LOCKED`).
6. **Thu thập dữ liệu quan trắc:** Sau khi khung thời gian dự đoán kết thúc, hệ thống tự động truy xuất dữ liệu thực đo từ nguồn đã chỉ định.
7. **Tất toán kết quả:** Phiên chuyển sang trạng thái đã chốt (`SETTLED`); hệ thống cộng điểm thưởng cho người đoán đúng hoặc khấu trừ điểm của người đoán sai.
8. **Phản hồi & Học thuật:** Ứng dụng hiển thị số liệu thực tế, công thức đối soát, lời giải thích hiện tượng và cập nhật tỷ lệ dự đoán chính xác của người chơi.

> **Nguyên tắc trải nghiệm không gián đoạn:** Người dùng không bị ép buộc phải sử dụng hết điểm hay tham gia mọi phiên. Việc chỉ đọc tài liệu, bỏ qua phiên dự đoán hoặc từ chối xem quảng cáo không làm hạn chế quyền truy cập các tính năng cơ bản của ứng dụng.

---

## 4. Cấu trúc & Phạm vi Phiên dự đoán (Market Specification)

### 4.1. Thuộc tính bắt buộc của một phiên dự đoán

Mỗi phiên dự đoán khi phát hành phải định nghĩa đầy đủ 12 thành phần sau:

 1. **Câu hỏi định lượng:** Dạng Có/Không hoặc tập lựa chọn hữu hạn, không mơ hồ.
 2. **Phạm vi địa lý:** Địa điểm cụ thể hoặc mã trạm quan trắc định danh.
 3. **Khung thời gian hiệu lực:** Thời điểm bắt đầu, thời điểm kết thúc kèm múi giờ chuẩn.
 4. **Đại lượng & Đơn vị đo:** Ví dụ: lượng mưa ($mm$), nhiệt độ ($^\circ\text{C}$), nồng độ bụi mịn ($\mu g/m^3$).
 5. **Ngưỡng thắng (Win Condition):** Điều kiện toán học rõ ràng (ví dụ: $\text{Tổng lượng mưa} > 1.0\text{ mm}$).
 6. **Nguồn dữ liệu đối soát (Settlement Source):** Tên cơ quan/hệ thống cung cấp dữ liệu thực đo chính thức.
 7. **Quy tắc tổng hợp dữ liệu:** Phương pháp tính toán từ dữ liệu thô (ví dụ: tổng tích lũy theo giờ, giá trị cực đại, hoặc trung bình cộng 24 giờ).
 8. **Thời điểm khóa dự đoán (Lock Time):** Mốc thời gian ngừng nhận dự đoán mới.
 9. **Tỷ lệ thưởng (Odds):** Hệ số nhân cố định cho từng phương án lựa chọn.
10. **Mốc thời gian vận hành:** Ngày giờ khởi tạo và thời điểm dự kiến công bố kết quả.
11. **Trạng thái vòng đời:** Trạng thái hiện tại của phiên.
12. **Chính sách hủy & hoàn điểm:** Điều kiện kích hoạt trạng thái hủy (`VOID`) khi nguồn dữ liệu thiếu hụt hoặc sai lệch.

### 4.2. Ví dụ chuẩn hóa

* **Chủ đề Thời tiết:** *"Từ 14:00 đến 18:00 ngày 01/12 (GMT+7) tại khu vực A, tổng lượng mưa quan trắc tích lũy tại trạm X có vượt 1,0 mm không?"*
* **Chủ đề Chất lượng không khí:** *"Chỉ số PM2.5 trung bình 24 giờ tại trạm quan trắc B trong ngày 01/12 có cao hơn mức trung bình 24 giờ của chính trạm B trong ngày 30/11 không?"*
  * *Quy chuẩn trạm đo:* Mọi phiên liên quan đến AQI hoặc PM2.5 bắt buộc chỉ định rõ mã trạm đo hoặc phương pháp tổng hợp đa trạm. Tuyệt đối không lấy số liệu của một trạm đơn lẻ để đại diện cho toàn thành phố nếu nội dung câu hỏi không nêu rõ quy ước này.

### 4.3. Phạm vi chủ đề môi trường trong v1.0

| Nhóm triển khai | Danh mục chủ đề | Lý do & Điều kiện áp dụng |
| :--- | :--- | :--- |
| **Đưa vào v1.0** | • Xác suất có mưa trong khung giờ cụ thể.<br>• Tổng lượng mưa vượt ngưỡng định sẵn.<br>• Nhiệt độ cao nhất ngày vượt ngưỡng.<br>• Nồng độ PM2.5 hoặc AQI tại trạm đo vượt ngưỡng.<br>• So sánh PM2.5 trung bình ngày hôm nay với hôm qua. | Dữ liệu quan trắc có độ trễ thấp, cập nhật theo giờ/ngày, có trạm đo cố định và phương pháp tổng hợp nhất quán. |
| **Loại trừ khỏi v1.0** | • Tổng lượng phát thải khí thải toàn thành phố *"hôm nay so với hôm qua"*.<br>• Các chỉ số dựa trên số liệu ước tính chưa công bố chính thức.<br>• Đại lượng thuộc khu vực chưa có trạm đo ổn định trong giai đoạn pilot. | Cần phân biệt rõ **nồng độ ô nhiễm trong không khí** (đo trực tiếp tại trạm) và **kiểm kê phát thải từ nguồn** (nhà máy, giao thông, điện lực — thường tổng hợp theo chu kỳ dài và công bố trễ nhiều tháng/năm). |

---

## 5. Cơ chế Tỷ lệ thưởng, Định giá AI & Quản trị rủi ro

### 5.1. Công thức tính điểm

* Tỷ lệ thưởng hiển thị dưới dạng bội số thập phân (ví dụ: `2.4×`).
* **Khi thắng:** $\text{Tổng điểm nhận về} = \text{Điểm đặt} \times \text{Tỷ lệ thưởng}$ *(đã bao gồm điểm gốc)*.
  * *Ví dụ:* Đặt **100 điểm** ở tỷ lệ **2.4×**. Nếu thắng, người chơi nhận về **240 điểm** (lãi ròng **140 điểm**).
* **Khi thua:** Bị khấu trừ đúng bằng số điểm đã đặt.
* **Khi phiên bị hủy (`VOID`):** Hoàn trả 100% số điểm đã đặt về ví người chơi.

### 5.2. Quy trình định giá bằng LLM & Kiểm soát an toàn (Guardrails)

LLM đóng vai trò hỗ trợ tính toán tỷ lệ đề xuất trước khi phiên mở, nhưng **Backend là nguồn sự thật duy nhất (Single Source of Truth)** quyết định số dư, tỷ lệ chính thức và kết quả thắng thua.

1. **Dữ liệu đầu vào gửi cho LLM:**
   * Nội dung câu hỏi và điều kiện thắng.
   * Xác suất dự báo từ các mô hình khí tượng/môi trường uy tín.
   * Chỉ số độ bất định (uncertainty) và chất lượng dữ liệu đầu vào.
   * Độ chính xác lịch sử của nguồn dự báo theo từng khu vực và loại câu hỏi.
   * Các ngưỡng giới hạn tỷ lệ và trần trả thưởng do hệ thống cấu hình.
2. **Dữ liệu đầu ra có cấu trúc từ LLM:**
   * Tỷ lệ đề xuất cho từng phương án, điểm tin cậy (confidence score), giải thích ngắn gọn và cờ cảnh báo rủi ro (warning flags).
3. **Kiểm tra & Khóa tỷ lệ tại Backend:**
   * Backend đối chiếu đề xuất của LLM với biên độ tỷ lệ cho phép, trần trả thưởng tối đa của phiên và hạn mức đặt của người chơi.
   * **Cơ chế dự phòng (Fallback):** Nếu LLM không phản hồi, trả về sai định dạng hoặc vượt ngưỡng an toàn, hệ thống tự động áp dụng công thức tính tỷ lệ dự phòng đã cấu hình sẵn hoặc tạm hoãn mở phiên.
   * **Tính bất biến:** Tỷ lệ thưởng được lưu kèm phiên bản dữ liệu/mô hình tại thời điểm duyệt và **cố định hoàn toàn** sau khi phiên chuyển sang trạng thái `OPEN`.

### 5.3. Tham số cấu hình vận hành (Admin Configurable)

* Mức điểm đặt tối thiểu và tối đa cho mỗi lượt dự đoán.
* Biên độ tỷ lệ thưởng nhỏ nhất (min odds) và lớn nhất (max odds).
* Tổng nghĩa vụ trả thưởng tối đa (exposure cap) của toàn bộ một phiên.
* Số lượng phiên tối đa một người chơi được tham gia trong ngày.
* Hạn mức điểm nhận từ quảng cáo mỗi ngày và mức điểm trợ cấp định kỳ khi số dư xuống thấp.

---

## 6. Hệ thống Điểm ảo & Tích hợp Quảng cáo

### 6.1. Nguồn cung điểm (Point Faucets)

* **Điểm khởi tạo:** Cấp một lần khi người dùng đăng ký tài khoản mới.
* **Điểm trợ cấp định kỳ:** Cấp tự động theo chu kỳ khi số dư của người chơi giảm dưới ngưỡng tối thiểu, đảm bảo người chơi luôn có thể quay lại trải nghiệm.
* **Điểm thắng dự đoán:** Nhận từ các phiên dự đoán chính xác.
* **Điểm từ quảng cáo có thưởng (Rewarded Ads):** Nhận khi người dùng chủ động chọn xem quảng cáo.

### 6.2. Quy tắc vận hành & Tuân thủ chính sách

* Điểm ảo không có giá trị quy đổi tiền tệ, không thể mua bán hoặc chuyển nhượng giữa các tài khoản.
* **Tuân thủ AdMob Rewarded Ads:** Quảng cáo có thưởng chỉ cấp vật phẩm/điểm dùng nội bộ trong ứng dụng; giao diện phải thông báo rõ số điểm nhận được trước khi người dùng bấm xem.
* **Chống gian lận (Anti-Fraud):** Giới hạn số lượt xem quảng cáo nhận thưởng mỗi ngày. Mọi giao dịch cộng điểm từ quảng cáo phải được xác thực phía máy chủ (Server-Side Verification) kèm mã định danh duy nhất để chống cộng điểm trùng lặp.

---

## 7. Trải nghiệm Học thuật & Khám phá Môi trường

### 7.1. Hồ sơ Dữ liệu Tham khảo (Research Brief)

Mỗi phiên dự đoán đi kèm một phiếu nghiên cứu cung cấp thông tin khách quan, không tiết lộ hay cam kết kết quả tương lai:

* **Giải thích khái niệm:** Tóm tắt ngắn gọn ý nghĩa của đại lượng đang dự đoán (ví dụ: ngưỡng mưa 1 mm tương đương mức độ mưa thực tế ra sao, chỉ số PM2.5 ảnh hưởng thế nào đến sức khỏe).
* **Biểu đồ trực quan:** Diễn biến lịch sử của chỉ số tại đúng địa điểm và khung giờ tương ứng trong những ngày/tuần trước.
* **Trích dẫn minh bạch:** Tên nguồn dữ liệu, liên kết gốc và dấu thời gian cập nhật gần nhất.
* **Ghi chú phân tích cá nhân:** Ô nhập liệu tùy chọn (*"Lý do tôi chọn phương án này?"*) giúp người chơi lưu lại lập luận của bản thân để đối chiếu sau khi có kết quả.

### 7.2. Vai trò & Giới hạn của LLM trong nội dung học thuật

* **Được phép:** Tóm tắt báo cáo từ nguồn dữ liệu đã được duyệt; diễn giải thuật ngữ khí tượng/môi trường sang ngôn ngữ phổ thông dễ hiểu; tạo câu hỏi trắc nghiệm củng cố kiến thức sau khi phiên kết thúc; phân tích nguyên nhân dẫn đến kết quả thực tế.
* **Nghiêm cấm:** Tự ý bịa đặt số liệu, tạo trích dẫn nguồn không tồn tại, hoặc sử dụng văn bản do LLM sinh ra làm căn cứ chốt thắng/thua.

---

## 8. Nguồn dữ liệu Quan trắc & Quy trình Tất toán

### 8.1. Nguyên tắc phân tách dữ liệu & Bản quyền API

* **Dữ liệu Dự báo (Forecast):** Chỉ dùng cho mục đích tham khảo trong Hồ sơ nghiên cứu và làm đầu vào tính tỷ lệ thưởng.
* **Dữ liệu Quan trắc (Observation):** Là căn cứ duy nhất để xác định kết quả thắng, thua hoặc hủy phiên.
* **Kiểm tra trước khi mở phiên:** Hệ thống bắt buộc xác minh trạm đo/nguồn chốt có dữ liệu hoạt động ổn định cho đúng tọa độ và khung thời gian. Đối với mạng lưới cảm biến chất lượng không khí (như OpenAQ), hệ thống phải kiểm tra dấu thời gian của phép đo mới nhất để tránh lấy nhầm dữ liệu cũ (stale data).
* **Tuân thủ giấy phép thương mại:** Nếu tích hợp dữ liệu từ Open-Meteo cho ứng dụng có hiển thị quảng cáo hoặc vận hành thương mại, đội ngũ phát triển phải đăng ký gói giấy phép thương mại phù hợp trước khi phát hành chính thức.

### 8.2. Quy tắc xử lý sự cố nguồn dữ liệu

| Tình huống sự cố | Hành động của hệ thống |
| :--- | :--- |
| **Thiếu hụt dữ liệu nghiêm trọng** trong khung thời gian dự đoán | Hủy phiên (`VOID`) và hoàn trả 100% điểm đã đặt cho người chơi. |
| **Nguồn chốt cập nhật chậm** hơn giờ dự kiến | Giữ phiên ở trạng thái `RESOLVING` (Đang chờ chốt) và gửi thông báo giải thích rõ cho người chơi. |
| **Nguồn dữ liệu hiệu chỉnh số liệu** sau khi công bố | Chỉ cập nhật lại kết quả nếu nằm trong quy tắc điều chỉnh đã công bố trước; lưu vết đầy đủ giá trị cũ, giá trị mới và lý do. |
| **Nguồn chốt gặp lỗi giữa chừng** khi phiên đang `OPEN` | Tuyệt đối không tự ý đổi sang nguồn dữ liệu khác. Phải hủy phiên hiện tại (`VOID`) và mở phiên mới nếu cần thiết. |

### 8.3. Vòng đời trạng thái phiên dự đoán (Market Lifecycle)

```text
DRAFT ──▶ REVIEW ──▶ OPEN ──▶ LOCKED ──▶ RESOLVING ──▶ SETTLED
            │                    │           │
            ▼                    ▼           ▼
         REJECTED               VOID        VOID
```

* `DRAFT`: Bản nháp do quản trị viên hoặc hệ thống khởi tạo.
* `REVIEW`: Đang chờ kiểm duyệt quy tắc, nguồn dữ liệu và tỷ lệ thưởng.
* `OPEN`: Đang mở nhận dự đoán từ người chơi; tỷ lệ thưởng được khóa cố định.
* `LOCKED`: Đã qua hạn chốt dự đoán; hệ thống ngừng nhận mọi giao dịch mới.
* `RESOLVING`: Khung thời gian dự đoán đã kết thúc; hệ thống đang thu thập và kiểm tra dữ liệu quan trắc.
* `SETTLED`: Đã chốt kết quả cuối cùng, hoàn tất cộng/trừ điểm và công bố giải thích.
* `VOID`: Phiên bị hủy do lỗi dữ liệu hoặc sự cố bất khả kháng; toàn bộ điểm cược được hoàn trả.
* `REJECTED`: Phiên không đạt tiêu chuẩn kiểm duyệt trước khi mở.

---

## 9. Kiến trúc Hệ thống & Mô hình Dữ liệu

### 9.1. Ngăn xếp công nghệ đề xuất (Tech Stack)

* **Ứng dụng di động:** Flutter (Android).
* **Nền tảng Web:** Flutter Web cho các thành phần tương tác ứng dụng; HTML tĩnh độc lập cho trang giới thiệu và trang chi tiết phiên dự đoán nhằm tối ưu SEO.
* **Backend API:** Đóng vai trò trung tâm xử lý nghiệp vụ, xác thực và là nguồn sự thật duy nhất cho số dư, tỷ lệ và kết quả.
* **Cơ sở dữ liệu quan hệ (RDBMS):** Đảm bảo tính chất nguyên tử (ACID) cho mọi giao dịch cộng/trừ điểm và tất toán phiên.
* **Tác vụ nền (Background Workers / Cron Jobs):** Tự động hóa việc lấy dữ liệu thời tiết, chuyển trạng thái khóa phiên, đối soát kết quả và đẩy thông báo.
* **Tích hợp AI (LLM Gateway):** Giao tiếp hoàn toàn qua Backend; tuyệt đối không lưu trữ API key trên mã nguồn phía client.

### 9.2. Các thực thể dữ liệu cốt lõi (Core Data Entities)

| Thực thể | Mô tả & Các trường thông tin trọng yếu |
| :--- | :--- |
| **`User`** | Thông tin tài khoản, khu vực quan tâm mặc định, cấu hình nhận thông báo. |
| **`Market`** | Câu hỏi dự đoán, phân loại chủ đề, địa điểm, khung thời gian, tỷ lệ thưởng chính thức, trạng thái vòng đời. |
| **`MarketRule`** | Ngưỡng thắng, đơn vị đo, công thức tổng hợp dữ liệu, định danh nguồn/trạm đo đối soát. |
| **`Prediction`** | Liên kết người dùng và phiên dự đoán, phương án đã chọn, số điểm đặt, tỷ lệ đã khóa tại thời điểm đặt, ghi chú cá nhân. |
| **`PointLedger`** | Sổ cái ghi nhận mọi biến động số dư (cộng thưởng, trừ cược, hoàn điểm, thưởng quảng cáo, trợ cấp định kỳ) kèm mã giao dịch duy nhất. |
| **`Observation`** | Giá trị quan trắc thực tế dùng để chốt phiên, đơn vị, thời điểm đo, nguồn cung cấp và phiên bản dữ liệu. |
| **`OddsProposal`** | Lưu vết lịch sử định giá của LLM: dữ liệu đầu vào, tỷ lệ đề xuất, phiên bản mô hình, thời điểm tạo và kết quả hậu kiểm của Backend. |
| **`ResearchSource`** | Tên nguồn tham khảo, đường dẫn URL, thời điểm truy xuất và nội dung tóm tắt hiển thị trong phiếu nghiên cứu. |
| **`MarketResolution`** | Kết quả cuối cùng của phiên, chi tiết phép tính đối soát, lý do chốt/hủy và thông tin người/tác vụ phê duyệt. |

### 9.3. Nguyên tắc Bảo mật, Toàn vẹn dữ liệu & Quyền riêng tư

* **Tính toàn vẹn giao dịch (Idempotency & Atomicity):** Mỗi giao dịch điểm trong `PointLedger` phải có khóa định danh duy nhất (idempotency key) để chống cộng/trừ lặp. Ràng buộc cơ sở dữ liệu không cho phép số dư tài khoản âm. Mỗi phiên dự đoán chỉ được phép tất toán (`SETTLED` hoặc `VOID`) duy nhất một lần.
* **Lưu vết hiển thị (Audit Snapshot):** Lưu trữ chính xác tỷ lệ và quy tắc mà người chơi đã nhìn thấy tại thời điểm bấm xác nhận đặt điểm.
* **Phân tách đặc quyền (RBAC):** Tách biệt chặt chẽ quyền truy cập giữa Người chơi, Tác vụ hệ thống tự động và Quản trị viên.
* **Bảo vệ quyền riêng tư (Privacy by Design):** Người dùng chọn thành phố hoặc khu vực quan tâm thủ công; ứng dụng không yêu cầu quyền truy cập tọa độ GPS chính xác của thiết bị.

---

## 10. Hệ thống Thông báo & Quản lý Múi giờ

* **Lịch phát hành cố định:** Thông báo phiên dự đoán mới được gửi vào khung giờ sáng (06:00) theo múi giờ địa phương của khu vực người dùng đã chọn.
* **Nhắc nhở trước giờ khóa:** Gửi thông báo nhắc nhở trước khi phiên chuyển sang trạng thái `LOCKED` (cho phép người dùng tùy chỉnh bật/tắt).
* **Thông báo kết quả minh bạch:** Chỉ gửi thông báo kết quả sau khi dữ liệu quan trắc đã được đối soát hoàn tất và phiên chuyển sang trạng thái `SETTLED` (hoặc thông báo rõ nếu đang ở trạng thái chờ `RESOLVING`).
* **Chuẩn hóa múi giờ:** Mọi mốc thời gian của phiên dự đoán đều lưu trữ kèm định danh múi giờ (IANA Timezone) và hiển thị quy đổi chính xác trên thiết bị của người chơi.

---

## 11. Danh mục Màn hình & Luồng chức năng

### 11.1. Ứng dụng Android (9 màn hình chính)

1. **Trang chủ (Home):** Hiển thị danh sách phiên đang mở, đồng hồ đếm ngược đến giờ khóa, số dư điểm hiện tại và danh sách phiên sắp mở.
2. **Chi tiết phiên dự đoán (Market Detail):** Câu hỏi, quy tắc thắng, tỷ lệ thưởng, hạn mức điểm đặt tối đa, hồ sơ nghiên cứu và nguồn tham khảo.
3. **Xác nhận dự đoán (Prediction Confirmation):** Tóm tắt phương án chọn, thanh trượt/ô nhập số điểm đặt, tính toán tức thì số điểm nhận về nếu thắng và nút xác nhận.
4. **Dự đoán của tôi (My Predictions):** Quản lý các phiên đã tham gia theo bộ lọc trạng thái: *Đang chờ kết quả*, *Đã thắng*, *Đã thua*, *Đã hoàn điểm*.
5. **Ví điểm & Lịch sử giao dịch (Point Wallet):** Hiển thị tổng số dư, lịch sử biến động từng giao dịch, nút xem quảng cáo có thưởng (kèm số lượt còn lại trong ngày) và thông tin điểm trợ cấp định kỳ.
6. **Chi tiết kết quả & Giải thích (Resolution & Insights):** Số liệu quan trắc thực tế, nguồn dữ liệu, phép tính đối soát, lời giải thích hiện tượng và câu hỏi củng cố kiến thức.
7. **Hồ sơ & Thống kê cá nhân (Profile & Analytics):** Biểu đồ độ chính xác dự đoán phân tách theo chủ đề, khu vực địa lý, loại câu hỏi và khoảng thời gian.
8. **Bảng xếp hạng (Leaderboard):** Xếp hạng theo tuần hoặc theo mùa; ưu tiên xếp hạng dựa trên **độ chính xác dự đoán** (kèm điều kiện số phiên tham gia tối thiểu) thay vì chỉ dựa trên tổng số dư điểm.
9. **Trung tâm thông báo (Notifications):** Lưu trữ thông báo phiên mới, nhắc nhở sắp khóa phiên, kết quả đối soát và cảnh báo trễ dữ liệu.

### 11.2. Trang Web Công khai (Xem & Chia sẻ)

* Trang chi tiết từng phiên dự đoán (tối ưu SEO và thẻ chia sẻ mạng xã hội Open Graph) hiển thị câu hỏi, thời hạn, tỷ lệ thưởng, hồ sơ nghiên cứu và nguồn dữ liệu.
* Trang tra cứu lịch sử và kết quả các phiên đã tất toán.
* Nút điều hướng (Deep Link / App Link) mở trực tiếp phiên tương ứng trên ứng dụng Android để tham gia đặt điểm.

### 11.3. Cổng Quản trị Nội bộ (Admin Portal)

* Trình khởi tạo và xem trước (Live Preview) giao diện phiên dự đoán.
* Bộ công cụ cấu hình địa điểm, mã trạm quan trắc, đơn vị đo và ngưỡng thắng.
* Bảng kiểm duyệt tỷ lệ thưởng do LLM đề xuất kèm lý do và cờ cảnh báo.
* Bảng điều khiển vòng đời phiên: duyệt mở (`OPEN`), khóa khẩn cấp (`LOCKED`), hủy và hoàn điểm (`VOID`).
* Trình kiểm tra dữ liệu đối soát thực tế, lịch sử điều chỉnh số liệu và công cụ tra cứu sổ cái điểm (`PointLedger`) để hỗ trợ người dùng.

---

## 12. Chỉ số Đo lường Hiệu quả Sản phẩm (Product KPIs)

### 12.1. Chỉ số Tương tác & Học thuật

* **Tỷ lệ đọc tài liệu trước khi chơi:** Tỷ lệ người dùng mở xem Hồ sơ nghiên cứu trước khi xác nhận đặt điểm.
* **Tỷ lệ kích hoạt (Activation Rate):** Tỷ lệ người dùng mới hoàn thành lượt dự đoán đầu tiên.
* **Tỷ lệ giữ chân (Retention Rate):** Chỉ số người dùng quay lại ứng dụng sau ngày 1 (D1), ngày 7 (D7) và ngày 30 (D30).
* **Tần suất tham gia:** Số phiên dự đoán trung bình mỗi người dùng tham gia trong một tuần.
* **Độ chính xác dự đoán:** Tỷ lệ đoán đúng trung bình của cộng đồng phân theo từng nhóm chủ đề (mưa, nhiệt độ, PM2.5).
* **Hiệu quả lan tỏa:** Số lượt chia sẻ liên kết phiên dự đoán và tỷ lệ nhấp mở trang Web công khai từ liên kết chia sẻ.

### 12.2. Chỉ số Vận hành & Kinh tế ảo (Guardrail Metrics)

* **Độ tin cậy dữ liệu:** Tỷ lệ phiên tất toán đúng hạn so với tỷ lệ phiên bị hủy (`VOID`) do lỗi nguồn quan trắc.
* **Sức khỏe nền kinh tế điểm:** Tỷ lệ người chơi bị hết sạch điểm trong ngày; lượng điểm phát hành qua quảng cáo có thưởng và tỷ lệ người dùng chủ động chọn xem quảng cáo.
* **Nguyên tắc bảo vệ chất lượng:** Việc tối ưu doanh thu quảng cáo tuyệt đối không được làm suy giảm độ chính xác của dữ liệu, tính minh bạch của tỷ lệ thưởng hoặc khả năng trải nghiệm miễn phí của người chơi.

---

## 13. Tiêu chí Nghiệm thu Phiên bản v1.0 (Definition of Done)

Phiên bản v1.0 được xem là sẵn sàng phát hành cho nhóm người dùng thử nghiệm (Closed Beta) khi đáp ứng đầy đủ 9 tiêu chí sau:

1. Quản trị viên có thể khởi tạo, kiểm duyệt và mở phiên dự đoán theo mẫu chuẩn với quy tắc đối soát rõ ràng.
2. Người chơi xem được hồ sơ nghiên cứu, chọn phương án và xác nhận đặt điểm trước thời điểm khóa phiên (`LOCKED`).
3. Tỷ lệ thưởng được cố định tuyệt đối sau khi phiên mở (`OPEN`) và lưu vết chính xác trên từng lượt dự đoán.
4. Hệ thống tự động đối soát dữ liệu quan trắc, thực hiện trả thưởng hoặc hoàn điểm đảm bảo nguyên tử và chỉ thực thi duy nhất một lần.
5. Người chơi tra cứu được lịch sử biến động số dư chi tiết và lời giải thích kèm nguồn dữ liệu sau khi phiên kết thúc.
6. Quảng cáo có thưởng hoạt động hoàn toàn tùy chọn, áp dụng đúng giới hạn lượt xem mỗi ngày và có xác thực máy chủ chống nhận điểm trùng.
7. Trang Web chia sẻ công khai hiển thị chính xác nội dung câu hỏi, tỷ lệ thưởng, thời hạn và trạng thái hiện tại của phiên.
8. Cơ chế kiểm tra đầu vào ngăn chặn thành công việc mở các phiên thiếu nguồn dữ liệu quan trắc hoặc không đủ điều kiện xác minh kết quả.
9. Hệ thống điểm ảo hoạt động khép kín hoàn toàn trong ứng dụng, không tồn tại tính năng chuyển nhượng hay quy đổi giá trị bên ngoài.