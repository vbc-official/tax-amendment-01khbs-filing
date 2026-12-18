# Lập hồ sơ khai bổ sung 01/KHBS (thời hiệu 5 năm Luật QLT 108/2025)

> **Nhóm chuyên môn:** Thuế & Kế toán Doanh nghiệp 2026 | **Kho độc lập:** `vbc-official/tax-amendment-01khbs-filing` | **Giấy phép:** MIT

Hướng dẫn lập hồ sơ khai bổ sung thuế (Tờ khai điều chỉnh, Bản giải trình khai bổ sung 01/KHBS và 01-1/KHBS) khi phát hiện sai sót kỳ cũ, kiểm soát thời hiệu 5 năm theo Luật Quản lý thuế 108/2025/QH15 và xử lý tiền chậm nộp.

---

## 1. Chức năng cốt lõi của Skill

Skill này giúp AI Agent và người dùng thực hiện trọn vẹn nghiệp vụ **Lập hồ sơ khai bổ sung 01/KHBS (thời hiệu 5 năm Luật QLT 108/2025)** theo quy trình chuẩn hóa:
1. **Kiểm tra & thu thập đủ đầu vào bắt buộc:** Tự động rà soát 4 trường dữ liệu đầu vào trước khi xử lý.
2. **Thực thi theo quy trình 5 bước chuẩn:** Dẫn dắt từng bước từ phân tích điều kiện, áp dụng căn cứ pháp lý đến hoàn thiện hồ sơ/kết quả đầu ra.
3. **Kiểm soát rủi ro & nghiệm thu:** Áp dụng các quy tắc kiểm soát bắt buộc, cảnh báo lỗi thường gặp và xuất checklist nghiệm thu 4 điểm.

## 2. Khi nào kích hoạt & Câu lệnh gọi mẫu

- Phát hiện sai sót trên tờ khai thuế đã nộp (01/GTGT, 03/TNDN, 05/KK-TNCN, 05/QTT-TNCN, 01/NTNN...) trước khi cơ quan thuế công bố quyết định thanh tra, kiểm tra.
- Cần kiểm tra kỳ thuế sai sót có còn trong thời hiệu khai bổ sung 5 năm theo Luật Quản lý thuế 108/2025/QH15 hay không.
- Xử lý chênh lệch tăng/giảm số thuế phải nộp hoặc tăng/giảm số thuế GTGT còn được khấu trừ chuyển kỳ sau.

**Ví dụ câu lệnh gọi AI Agent (Prompt mẫu):**
- *"Áp dụng skill `tax-amendment-01khbs-filing` để thực hiện: Lập hồ sơ khai bổ sung 01/KHBS (thời hiệu 5 năm Luật QLT 108/2025)."*
- *"Kiểm tra dữ liệu đầu vào và lập checklist nghiệm thu cho nghiệp vụ Lập hồ sơ khai bổ sung 01/KHBS (thời hiệu 5 năm Luật QLT 108/2025)."*
- *"Hướng dẫn chi tiết từng bước và cảnh báo lỗi thường gặp khi làm Lập hồ sơ khai bổ sung 01/KHBS (thời hiệu 5 năm Luật QLT 108/2025)."*

## 3. Căn cứ pháp lý & Chuẩn nghiệp vụ

- Luật Quản lý thuế 108/2025/QH15 (quy định thời hiệu khai bổ sung hồ sơ khai thuế là 05 năm kể từ ngày hết hạn nộp hồ sơ khai thuế của kỳ tính thuế có sai, sót).
- Nghị định 126/2020/NĐ-CP và Thông tư 80/2021/TT-BTC về mẫu biểu 01/KHBS, 01-1/KHBS và nguyên tắc khai bổ sung.
- Nghị định 125/2020/NĐ-CP về nguyên tắc miễn xử phạt vi phạm hành chính về thuế nếu tự giác khai bổ sung và nộp đủ tiền thuế, tiền chậm nộp trước khi thanh tra.

## Quy chuẩn Kỹ thuật Trình bày Văn bản & Hợp đồng Chuẩn Nhà nước (Nghị định 30/2020/NĐ-CP)

Khi soạn thảo hoặc xuất bản in văn bản hành chính, hợp đồng, hồ sơ thủ tục hành chính, bắt buộc tuân thủ **Phụ lục I Nghị định 30/2020/NĐ-CP**:

| Thành phần kỹ thuật | Quy chuẩn bắt buộc |
| :--- | :--- |
| **Khổ giấy** | Khổ **A4 (210 mm x 297 mm)**, mặc định trình bày theo chiều dài (portrait); chỉ xoay ngang (landscape) khi có bảng, biểu rộng không làm phụ lục riêng. |
| **Định lề trang** | Lề trên: **20-25 mm** - Lề dưới: **20-25 mm** - Lề trái: **30-35 mm** - Lề phải: **15-20 mm**. |
| **Phông chữ & Bảng mã** | Phông **Times New Roman**, bảng mã **Unicode (TCVN 6909:2001)**, chữ **màu đen**. |
| **Cỡ chữ nội dung chính** | Cỡ **13 hoặc 14** (kiểu chữ đứng); lùi đầu dòng đoạn 1 cm hoặc 1,27 cm; khoảng cách đoạn tối thiểu 6 pt; giãn dòng đơn đến 1,5 lines. |
| **Đánh số trang** | Đánh bằng **chữ số Ả Rập** (cỡ 13-14, kiểu chữ đứng), **canh giữa lề trên** và **ẩn số trang 1**. |
| **Thể thức đầu trang** | Quốc hiệu (12-13 pt in hoa đậm) & Tiêu ngữ (13-14 pt đậm, gạch chân liền); Tên cơ quan (12-13 pt in hoa đậm, gạch dưới dài 1/3-1/2); Số/ký hiệu (13 pt đứng); Địa danh, ngày tháng năm (13-14 pt nghiêng, ngày < 10 và tháng 1, 2 thêm số 0). |

Mẫu HTML/CSS in A4 chuẩn đã được đính kèm sẵn tại `templates/mau-van-ban-a4-nd30.html`.


## 4. Dữ liệu đầu vào cần chuẩn bị

| Trường dữ liệu | Mô tả & Yêu cầu cụ thể |
| :--- | :--- |
| **Tờ khai gốc đã nộp** | File XML/PDF tờ khai của kỳ có sai sót và các kỳ tiếp theo (nếu có ảnh hưởng liên hoàn đến chỉ tiêu [43] VAT). |
| **Nguyên nhân & số liệu đúng** | Hóa đơn bỏ sót, hóa đơn điều chỉnh, chứng từ chi phí bị loại hoặc sai số học cần điều chỉnh. |
| **Tình trạng thanh kiểm tra** | Xác nhận cơ quan thuế đã ban hành Quyết định thanh tra/kiểm tra tại trụ sở cho kỳ thuế đó hay chưa. |
| **Ngày dự kiến nộp tiền** | Ngày thực tế nộp tiền thuế chênh lệch tăng và tiền chậm nộp vào NSNN. |

**Mẫu JSON đầu vào (`input.json`):**
```json
{
  "Tờ khai gốc đã nộp": "<File XML/PDF tờ khai của kỳ có sai sót và các kỳ>",
  "Nguyên nhân & số liệu đúng": "<Hóa đơn bỏ sót, hóa đơn điều chỉnh, chứng từ chi>",
  "Tình trạng thanh kiểm tra": "<Xác nhận cơ quan thuế đã ban hành Quyết định tha>",
  "Ngày dự kiến nộp tiền": "<Ngày thực tế nộp tiền thuế chênh lệch tăng và ti>"
}
```

## 5. Quy trình thực hiện chi tiết từng bước

### Bước 1: Kiểm tra điều kiện và thời hiệu khai bổ sung (5 năm)
  - Kiểm tra kỳ thuế sai sót có nằm trong thời hiệu 05 năm kể từ ngày hết hạn nộp tờ khai gốc theo Luật Quản lý thuế 108/2025/QH15 hay không.
  - Xác nhận kỳ thuế chưa có Quyết định thanh tra/kiểm tra tại trụ sở (nếu đã có quyết định thì quy trình xử lý sẽ khác tùy trường hợp tăng/giảm nghĩa vụ).

### Bước 2: Lập Tờ khai bổ sung và giải trình 01/KHBS, 01-1/KHBS
  - Mở tờ khai kỳ sai sót ở trạng thái 'Khai bổ sung' (chọn lần bổ sung thứ N), nhập số liệu đúng vào các chỉ tiêu tương ứng.
  - Tổng hợp chênh lệch trên Phụ lục 01-1/KHBS và lập Tờ khai 01/KHBS; ghi rõ lý do điều chỉnh trong phần giải trình.

### Bước 3: Xử lý ảnh hưởng liên hoàn đối với thuế GTGT (chỉ tiêu [43] -> [37]/[38])
  - Nếu khai bổ sung kỳ cũ làm TĂNG số thuế GTGT còn được khấu trừ (tăng [43]): đưa phần chênh lệch tăng vào chỉ tiêu [38] ('Điều chỉnh tăng thuế GTGT còn được khấu trừ của các kỳ trước') của kỳ hiện tại.
  - Nếu khai bổ sung kỳ cũ làm GIẢM số thuế GTGT còn được khấu trừ (giảm [43]): đưa phần chênh lệch giảm vào chỉ tiêu [37] của kỳ hiện tại (KHÔNG sửa lại chuỗi tờ khai các kỳ trung gian).

### Bước 4: Tính và nộp ngay số thuế tăng thêm + tiền chậm nộp
  - Nếu phát sinh số thuế phải nộp tăng thêm, tính tiền chậm nộp = Số thuế tăng thêm x 0,03%/ngày x Số ngày từ ngày tiếp theo hạn nộp gốc đến ngày thực nộp.
  - Nộp tiền thuế gốc và tiền chậm nộp (tiểu mục 4911/4917...) vào NSNN ngay trong ngày nộp 01/KHBS.

### Bước 5: Hạch toán điều chỉnh sổ kế toán và lưu hồ sơ
  - Ghi nhận bút toán điều chỉnh sổ sách kế toán (hoặc hồi tố theo VAS 29 nếu trọng yếu).
  - Lưu trọn bộ tờ khai bổ sung, 01/KHBS, 01-1/KHBS, chứng từ nộp tiền và tài liệu chứng minh sai sót.

## 6. Công thức, Định mức & Quy tắc kiểm soát

- Thời hiệu khai bổ sung hồ sơ khai thuế: 05 năm kể từ ngày hết hạn nộp hồ sơ khai thuế của kỳ có sai, sót (Luật QLT 108/2025/QH15).
- Tiền chậm nộp = Số thuế phải nộp tăng thêm x 0,03%/ngày x Số ngày chậm nộp.
- Quy tắc VAT liên hoàn: Chỉ sửa tờ khai của kỳ bị sai, sau đó đẩy chênh lệch chỉ tiêu [43] vào chỉ tiêu [37] (giảm khấu trừ) hoặc [38] (tăng khấu trừ) trên tờ khai 01/GTGT của kỳ hiện tại.

## 7. Lỗi thường gặp & Checklist nghiệm thu

### Lỗi thực tế cần tránh
- [!] Khi sửa chỉ tiêu [43] của kỳ cũ lại đi khai bổ sung hàng loạt tất cả các tờ khai từ kỳ đó đến nay thay vì dùng chỉ tiêu [37]/[38] tại kỳ hiện tại.
- [!] Nộp 01/KHBS làm tăng số thuế phải nộp nhưng quên nộp tiền thuế và tiền chậm nộp kèm theo, dẫn đến bị cưỡng chế hoặc tiếp tục tính chậm nộp.
- [!] Không ghi rõ lý do giải trình hoặc thiếu chứng từ đính kèm khi khai bổ sung làm giảm số thuế phải nộp.

### Checklist đầu ra bắt buộc
- [ ] Tờ khai bổ sung (XML/PDF) kèm Mẫu 01/KHBS và Phụ lục 01-1/KHBS.
- [ ] Bảng tính chi tiết tiền chậm nộp 0,03%/ngày đến ngày thực nộp.
- [ ] Giấy nộp tiền NSNN (thuế gốc tăng thêm + tiền chậm nộp).
- [ ] Bút toán hạch toán điều chỉnh trên sổ kế toán (và cập nhật chỉ tiêu [37]/[38] nếu là VAT).

## 8. Hướng dẫn Cài đặt & Cấu trúc Kho

### Cài đặt trực tiếp vào dự án / công cụ AI
```bash
git clone https://github.com/vbc-official/tax-amendment-01khbs-filing.git
```

- **Antigravity Plugin:** chép thư mục này vào `%USERPROFILE%\.gemini\config\plugins\tax-amendment-01khbs-filing` (Windows) hoặc `~/.gemini/config/plugins/tax-amendment-01khbs-filing` (macOS/Linux).
- **Standalone Skill (Antigravity / Claude Code / Codex / Cursor / Gemini CLI):** chép `skills/tax-amendment-01khbs-filing/` vào `.agents/skills/tax-amendment-01khbs-filing` hoặc `.claude/skills/tax-amendment-01khbs-filing`.

### Cấu trúc tệp trong Repository
```text
tax-amendment-01khbs-filing/
├── SKILL.md                              # Hướng dẫn chuẩn cho AI Agent (YAML + 6 mục)
├── skills/tax-amendment-01khbs-filing/SKILL.md         # Bản tương thích Plugin/Agents
├── plugin.json                           # Metadata Antigravity Plugin
├── README.md                             # Tài liệu hướng dẫn đầy đủ
├── templates/mau-van-ban-a4-nd30.html  # Mẫu in A4 chuẩn NĐ 30/2020/NĐ-CP
└── assets/icon.svg
```

## Giấy phép

MIT License - Copyright (c) 2026 Vietnam Enterprise Community Development Co., Ltd. (VBC).
