# DentaScan AI · دنتاسكان

Oral disease detection from a photo. The EfficientNet-B0 model runs **in the browser** with ONNX Runtime Web, so no photo leaves the device.

- **Live demo:** https://jasser7.github.io/dentascan-ai/
- **Model:** EfficientNet-B0 (PyTorch, exported to ONNX), 224×224 RGB input, 5 classes
- **Classes:** Calculus, Caries, Gingivitis, Hypodontia, Ulcers

## What it does

1. Pick a clear photo of the mouth or teeth.
2. The model returns a probability for each condition.
3. The app shows the top condition with its confidence, the other probabilities, and the usual treatment, medication and self-care advice.
4. Results can be saved to a local history.

Arabic and English UI, RTL by default.

## Stack

- Flutter 3.50 (Dart) — web build for the demo
- ONNX Runtime Web — in-browser inference, no backend needed
- FastAPI + PyTorch — optional local server (`server/`) for native builds
- shared_preferences — local history

## Run locally

```bash
flutter pub get
flutter run -d chrome
```

## Build the web app

```bash
flutter build web --release --base-href /dentascan-ai/
```

## Optional: native build with the FastAPI server

```bash
cd server && pip install -r requirements.txt && uvicorn app:app --port 8000
flutter build apk --dart-define=DENTAL_API=http://10.0.2.2:8000
```

## Disclaimer

AI-assisted preliminary result. Not a substitute for a dentist.

## ملاحظة عن بناء الويب / Web build note

`web/index.html` و`web/manifest.json` هما **المصدر** اللي بيستخدمه `flutter build web`، واللي على `gh-pages` هو **ناتج البناء**.
أي تعديل يدوي في `web/` (عنوان، og tags، مَنيفست، صورة `web/og.jpg`) لازم يتبعه:

```bash
flutter build web --release --base-href /dentascan-ai/
```

ونشر الناتج على `gh-pages` — وإلا التعديل مش هيظهر على الموقع، أو يتمسح في أول بناء.

`web/index.html` and `web/manifest.json` are the **source**; `gh-pages` holds the **build output**. Any manual edit under `web/` must be followed by a rebuild and redeploy, or it will not reach the live site and will be lost on the next build.
