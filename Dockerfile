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

# InsightFace buffalo_l-Ordner bereitstellen (Modell laedt beim ersten Lauf)
RUN mkdir -p /comfyui/models/insightface/models/buffalo_l
