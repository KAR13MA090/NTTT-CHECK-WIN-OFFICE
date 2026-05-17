# 🛠️ Tool Hỗ Trợ Bản Quyền Windows & Office

> **Tác giả:** NTTT × GÓC NHÌN MÙ ĐEN  
> **Phiên bản:** 1.0  
> **Hệ điều hành hỗ trợ:** Windows 7 / 8 / 10 / 11

---

## 📦 Danh sách công cụ

### 1. `Check ban quyen Win-Office.cmd` — Kiểm tra bản quyền

**Chức năng:**
- Kiểm tra trạng thái kích hoạt của **Windows** (dùng `slmgr.vbs`)
- Kiểm tra trạng thái bản quyền của **Microsoft Office** các phiên bản:
  - Office 2010, 2013, 2016, 2019 (cả bản MSI và Click-to-Run C2R)
  - Tự phát hiện phiên bản Office đang cài (32-bit / 64-bit)

**Cách dùng:**
1. Chuột phải vào file → **Run as administrator**
2. Script tự động quét và hiển thị trạng thái từng sản phẩm
3. Nhấn phím bất kỳ để thoát sau khi xem xong

**Yêu cầu:**
- Phải chạy với quyền **Administrator**
- Windows cần có `cscript.exe` và `slmgr.vbs` (mặc định có sẵn)

---

### 2. `lam_sach_win_office.bat` — Xoá bản quyền / Reset kích hoạt

**Chức năng:**
- Xoá key bản quyền **Windows** hiện tại (`slmgr /upk`, `/cpky`)
- Phát hiện và xoá tất cả **product key Office** đang được cài
- Xoá các **scheduled task** liên quan đến KMS activation:
  - `Activation-Renewal`, `AutoKMS`, `KMS_VL_ALL`, v.v.
- Xoá các **thư mục activation** trong `C:\ProgramData\`
- Reset trạng thái licensing của Windows (`slmgr /rearm`)
- Tự động **khởi động lại máy** sau 15 giây để áp dụng

**Cách dùng:**
1. Chuột phải vào file → **Run as administrator**
2. Script tự chạy toàn bộ 7 bước, không cần thao tác thêm
3. Máy sẽ tự restart sau 15 giây

> ⚠️ **Lưu ý:** Script này sẽ **xoá toàn bộ bản quyền** Windows và Office. Chỉ dùng khi muốn reset để kích hoạt lại từ đầu.

**Yêu cầu:**
- Phải chạy với quyền **Administrator**
- Đóng tất cả ứng dụng Office trước khi chạy (script tự tắt nếu đang mở)

---

## ⚙️ Lưu ý chung

- Các banner hiển thị trong script đã được **mã hoá bằng Base64 (PowerShell EncodedCommand)** để bảo vệ thương hiệu, tránh bị sao chép hoặc chỉnh sửa.
- Script không gửi dữ liệu ra ngoài, hoàn toàn chạy **offline**.
- Không cần cài thêm phần mềm nào.

---

## 👤 Tác giả

| Thông tin | Chi tiết |
|-----------|----------|
| Tên | **Nguyễn Trịnh Tuấn Tú (NTTT)** |
| Thương hiệu | **GÓC NHÌN MÙ ĐEN** |
| Công cụ | Check Ban Quyền Win-Office · Làm Sạch Win-Office |

> *"Tool được làm bởi NTTT × GÓC NHÌN MÙ ĐEN"*
