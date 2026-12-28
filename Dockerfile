FROM vastai/comfy:v0.50.0-cuda-13.2-py312

LABEL org.opencontainers.image.source="https://github.com/rustyaos/minimax-h3-sulphur"
LABEL org.opencontainers.image.description="Vast.ai ComfyUI image with Sulphur-3 INT8 MiniMax H3 weights"

# Download inside the build so the runner does not keep a second 40 GB copy
# beside the image layers. Weights stay outside /opt/workspace-internal so
# Vast's first-boot copy does not duplicate them onto the instance volume.
RUN mkdir -p /opt/h3-models/diffusion_models /opt/h3-models/text_encoders /opt/h3-models/vae /opt/h3-models/workflows \
    && curl -L --fail --retry 8 --retry-delay 4 --retry-all-errors \
      -o /opt/h3-models/vae/minimax_h3_audio_vae_fp32.safetensors \
      https://huggingface.co/Comfy-Org/MiniMax-H3/resolve/main/vae/minimax_h3_audio_vae_fp32.safetensors \
    && echo "8e505d95dd1561d47abd43d4238fd40d9bb1ae9e147ed0a4cba778d76ae4db48  /opt/h3-models/vae/minimax_h3_audio_vae_fp32.safetensors" | sha256sum -c - \
    && curl -L --fail --retry 8 --retry-delay 4 --retry-all-errors \
      -o /opt/h3-models/vae/minimax_h3_video_vae_int8_convrot.safetensors \
      https://huggingface.co/Comfy-Org/MiniMax-H3/resolve/main/vae/minimax_h3_video_vae_int8_convrot.safetensors \
    && echo "52a2c8c73583c86e4f41cdcce3a6ad0ea562987bc0bf3d60a0cef5f5c8e60c0e  /opt/h3-models/vae/minimax_h3_video_vae_int8_convrot.safetensors" | sha256sum -c - \
    && curl -L --fail --retry 8 --retry-delay 4 --retry-all-errors \
      -o /opt/h3-models/text_encoders/qwen3vl_32b_minimax_h3_nvfp4_awq.safetensors \
      https://huggingface.co/Comfy-Org/MiniMax-H3/resolve/main/text_encoders/qwen3vl_32b_minimax_h3_nvfp4_awq.safetensors \
    && echo "35a88d51044231fe332301d7a62aa81e3f2cba62febeb446e2c1e3e0ef76f2c6  /opt/h3-models/text_encoders/qwen3vl_32b_minimax_h3_nvfp4_awq.safetensors" | sha256sum -c - \
    && curl -L --fail --retry 8 --retry-delay 4 --retry-all-errors \
      -o /opt/h3-models/diffusion_models/sulphur3-int8-convrot.safetensors \
      https://huggingface.co/n3k0d3v/Sulphur3-INT8-ConvRot/resolve/main/sulphur3-int8-convrot.safetensors \
    && echo "3041e4158d495e8dc39c12485991432d80f2ba2cbd91f17a27dbe356858d4f08  /opt/h3-models/diffusion_models/sulphur3-int8-convrot.safetensors" | sha256sum -c -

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
