FROM runpod/worker-comfyui:5.8.6-base

# IPAdapter FaceID: Custom-Nodes inkl. insightface (Gesichtserkennung)
RUN comfy-node-install comfyui_ipadapter_plus

# InsightFace buffalo_l (Face-Erkennungsmodell) fest ins Image backen,
# damit es nicht bei jedem Worker-Start neu geladen werden muss
RUN mkdir -p /comfyui/models/insightface/models/buffalo_l
