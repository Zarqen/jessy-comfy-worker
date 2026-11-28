FROM runpod/worker-comfyui:5.8.6-base

# IPAdapter FaceID: Custom-Nodes inkl. insightface (Gesichtserkennung)
RUN comfy-node-install comfyui_ipadapter_plus

# insightface als Python-Paket (comfy-node-install installiert die Node, aber NICHT deren pip-Requirements)
RUN pip install --no-cache-dir insightface onnxruntime-gpu scipy future

# FaceID-Modelle direkt ins Image backen (der Worker scannt Network Volumes
# nur nach Standard-Ordnern, ipadapter gehoert nicht dazu -> deshalb backen)
RUN comfy model download --url https://huggingface.co/h94/IP-Adapter-FaceID/resolve/main/ip-adapter-faceid-plusv2_sdxl.bin --relative-path models/ipadapter --filename ip-adapter-faceid-plusv2_sdxl.bin

RUN comfy model download --url https://huggingface.co/h94/IP-Adapter-FaceID/resolve/main/ip-adapter-faceid-plusv2_sdxl_lora.safetensors --relative-path models/loras --filename ip-adapter-faceid-plusv2_sdxl_lora.safetensors

RUN comfy model download --url https://huggingface.co/h94/IP-Adapter/resolve/main/models/image_encoder/model.safetensors --relative-path models/clip_vision --filename CLIP-ViT-H-14-laion2B-s32B-b79K.safetensors

# InsightFace buffalo_l WIRKLICH herunterladen und entpacken.
# Achtung: KEIN leeres Verzeichnis anlegen! insightface ueberspringt den Download,
# sobald der Ordner existiert, und crasht dann beim Laden (leere Fehlermeldung).
RUN python -c "import urllib.request; urllib.request.urlretrieve('https://github.com/deepinsight/insightface/releases/download/model-zoo/buffalo_l.zip', '/tmp/buffalo_l.zip')" && python -m zipfile -e /tmp/buffalo_l.zip /comfyui/models/insightface/models/buffalo_l/ && ls /comfyui/models/insightface/models/buffalo_l/
