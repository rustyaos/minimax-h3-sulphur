FROM vastai/comfy:v0.50.0-cuda-13.2-py312

LABEL org.opencontainers.image.source="https://github.com/rustyaos/minimax-h3-sulphur"
LABEL org.opencontainers.image.description="Vast.ai ComfyUI image with Sulphur-3 INT8 MiniMax H3 weights"

# Keep the large weights outside /opt/workspace-internal so Vast's first-boot
# copy does not duplicate ~40 GB onto the instance volume.
COPY models/diffusion_models/sulphur3-int8-convrot.safetensors /opt/h3-models/diffusion_models/sulphur3-int8-convrot.safetensors
COPY models/text_encoders/qwen3vl_32b_minimax_h3_nvfp4_awq.safetensors /opt/h3-models/text_encoders/qwen3vl_32b_minimax_h3_nvfp4_awq.safetensors
COPY models/vae/minimax_h3_video_vae_int8_convrot.safetensors /opt/h3-models/vae/minimax_h3_video_vae_int8_convrot.safetensors
COPY models/vae/minimax_h3_audio_vae_fp32.safetensors /opt/h3-models/vae/minimax_h3_audio_vae_fp32.safetensors
COPY workflows/h3_sulphur_t2v.json /opt/h3-models/workflows/h3_sulphur_t2v.json

RUN mkdir -p \
      /opt/workspace-internal/ComfyUI/models/diffusion_models \
      /opt/workspace-internal/ComfyUI/models/unet \
      /opt/workspace-internal/ComfyUI/models/text_encoders \
      /opt/workspace-internal/ComfyUI/models/vae \
      /opt/workspace-internal/ComfyUI/user/default/workflows \
    && ln -sfn /opt/h3-models/diffusion_models/sulphur3-int8-convrot.safetensors \
      /opt/workspace-internal/ComfyUI/models/diffusion_models/sulphur3-int8-convrot.safetensors \
    && ln -sfn /opt/h3-models/diffusion_models/sulphur3-int8-convrot.safetensors \
      /opt/workspace-internal/ComfyUI/models/unet/sulphur3-int8-convrot.safetensors \
    && ln -sfn /opt/h3-models/text_encoders/qwen3vl_32b_minimax_h3_nvfp4_awq.safetensors \
      /opt/workspace-internal/ComfyUI/models/text_encoders/qwen3vl_32b_minimax_h3_nvfp4_awq.safetensors \
    && ln -sfn /opt/h3-models/vae/minimax_h3_video_vae_int8_convrot.safetensors \
      /opt/workspace-internal/ComfyUI/models/vae/minimax_h3_video_vae_int8_convrot.safetensors \
    && ln -sfn /opt/h3-models/vae/minimax_h3_audio_vae_fp32.safetensors \
      /opt/workspace-internal/ComfyUI/models/vae/minimax_h3_audio_vae_fp32.safetensors \
    && ln -sfn /opt/h3-models/workflows/h3_sulphur_t2v.json \
      /opt/workspace-internal/ComfyUI/user/default/workflows/h3_sulphur_t2v.json
