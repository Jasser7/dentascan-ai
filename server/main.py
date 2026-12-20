"""BoneScan AI - local inference API.

Run:
    pip install -r requirements.txt
    uvicorn main:app --host 0.0.0.0 --port 8000

POST /predict  (multipart form field: file)  ->  class, confidence, medical_advice
"""
from io import BytesIO
from pathlib import Path

import keras
import numpy as np
from fastapi import FastAPI, File, UploadFile
from fastapi.middleware.cors import CORSMiddleware
from PIL import Image

MODEL_PATH = Path(__file__).parent / "bones_model.h5"
IMAGE_SIZE = 640
CLASSES = [
    "Avulsion fracture",
    "Comminuted fracture",
    "Hairline Fracture",
    "Impacted fracture",
    "Oblique fracture",
    "Spiral Fracture",
]

MEDICAL_ADVICE = {
    "Avulsion fracture": ("Rest, ice, elevation and immobilization.", "Rarely required", "4 - 8 weeks"),
    "Comminuted fracture": ("Orthopedic evaluation and fixation.", "Usually required (ORIF)", "3 - 6 months"),
    "Hairline Fracture": ("Splint or boot, restricted weight bearing.", "No", "6 - 8 weeks"),
    "Impacted fracture": ("Immobilization with a cast.", "Depends on displacement", "8 - 12 weeks"),
    "Oblique fracture": ("Reduction and casting.", "If unstable", "8 - 10 weeks"),
    "Spiral Fracture": ("Immobilization and strict rest.", "Often required", "3 - 4 months"),
}


class CustomDense(keras.layers.Dense):
    """The saved model was built with a Keras version that added
    `quantization_config` to Dense configs; drop it when loading."""

    def __init__(self, *args, **kwargs):
        kwargs.pop("quantization_config", None)
        super().__init__(*args, **kwargs)


model = keras.models.load_model(
    MODEL_PATH, custom_objects={"Dense": CustomDense}, compile=False
)

app = FastAPI(title="BoneScan AI API")
app.add_middleware(
    CORSMiddleware,
    allow_origins=["*"],
    allow_methods=["*"],
    allow_headers=["*"],
)


def preprocess(image: Image.Image) -> np.ndarray:
    image = image.convert("RGB").resize((IMAGE_SIZE, IMAGE_SIZE))
    array = np.asarray(image, dtype="float32") / 255.0
    return np.expand_dims(array, axis=0)


@app.get("/")
def health():
    return {"status": "ok", "model": "bone-fracture-cnn", "classes": CLASSES}


@app.post("/predict")
async def predict(file: UploadFile = File(...)):
    image = Image.open(BytesIO(await file.read()))
    probs = model.predict(preprocess(image), verbose=0)[0]
    index = int(np.argmax(probs))
    label = CLASSES[index]
    treatment, surgery, recovery = MEDICAL_ADVICE[label]
    return {
        "class": label,
        "confidence": round(float(probs[index]) * 100, 2),
        "probabilities": {c: round(float(p), 4) for c, p in zip(CLASSES, probs)},
        "medical_advice": {
            "treatment_plan": treatment,
            "surgery_required": surgery,
            "recovery_time": recovery,
        },
        "disclaimer": "AI-generated preliminary result. Always consult a physician.",
    }
