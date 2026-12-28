# MiniMax H3 Sulphur

Vast.ai ComfyUI image with the Sulphur-3 INT8 MiniMax H3 DiT, the NVFP4 H3 text encoder, and the H3 video/audio VAEs baked in.

Image: `ghcr.io/rustyaos/minimax-h3-sulphur:cuda13.2`

## Vast.ai

- Image: `ghcr.io/rustyaos/minimax-h3-sulphur:cuda13.2`
- Disk: 80 GB or more
- GPU: RTX 5090 32 GB, CUDA 13
- Launch mode: Jupyter + SSH, or the image entrypoint
- ComfyUI: port 8188
- Workflow: `h3_sulphur_t2v.json`
- DiT: `sulphur3-int8-convrot.safetensors`

The weights live in `/opt/h3-models` and are linked into ComfyUI on boot.
