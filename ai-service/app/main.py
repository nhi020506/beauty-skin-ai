# dich vu AI phan tich da: nhan anh khuon mat, tra ket qua phat hien mun
# cach chay (trong thu muc ai-service, da kich hoat venv):
#   uvicorn app.main:app --reload --port 8000
from fastapi import FastAPI, File, UploadFile
from fastapi.responses import JSONResponse

app = FastAPI(title="Beauty Skin AI - ai-service")


# kiem tra dich vu con song
@app.get("/health")
def health():
    return {"status": "ok"}


# phan tich anh da mat
# TODO: nap model YOLO tu models/best.pt (1 lan khi khoi dong), chay suy luan tren anh,
#       tra ve loai da + danh sach vung mun (ClassName, Confidence, Bbox) (giai doan 6)
@app.post("/analyze")
async def analyze(file: UploadFile = File(...)):
    return JSONResponse(
        status_code=501,
        content={"message": "Chua lam - giai doan 6", "filename": file.filename},
    )
