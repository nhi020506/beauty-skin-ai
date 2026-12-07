# AI Service - Beauty Skin AI

Dịch vụ AI phát hiện mụn từ ảnh, dùng **Ultralytics YOLO** và **FastAPI**. Yêu cầu **Python 3.11**.

## Cài đặt (PowerShell)

```powershell
# 1. Tạo môi trường ảo (chỉ làm 1 lần)
py -3.11 -m venv venv

# 2. Kích hoạt môi trường ảo
.\venv\Scripts\Activate.ps1

# 3. Cài thư viện
pip install -r requirements.txt
```

> Nếu PowerShell báo lỗi không cho chạy script khi kích hoạt, chạy lệnh sau một lần rồi kích hoạt lại:
> `Set-ExecutionPolicy -Scope CurrentUser RemoteSigned`

## Huấn luyện mô hình

Máy phát triển **không có GPU**, nên việc train mô hình YOLO được thực hiện trên **Google Colab** (bật GPU miễn phí). Sau khi train xong, tải file trọng số (`best.pt`) về máy để dùng cho dịch vụ này.

> Các file `*.pt` và thư mục `runs/` không được commit lên git (đã chặn trong `.gitignore`).
