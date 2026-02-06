FROM runpod/worker-comfyui:latest

# Install custom nodes
WORKDIR /comfyui/custom_nodes

RUN git clone https://github.com/kijai/ComfyUI-KJNodes.git \
 && git clone https://github.com/rgthree/rgthree-comfy.git \
 && git clone https://github.com/Kosinkadink/ComfyUI-VideoHelperSuite.git \
 && git clone https://github.com/yolain/ComfyUI-Easy-Use.git \
 && git clone https://github.com/Suzie1/ComfyUI_Comfyroll_CustomNodes.git

# Install requirements for any custom node that has them
RUN for d in */; do \
      if [ -f "$d/requirements.txt" ]; then pip install -r "$d/requirements.txt"; fi; \
    done

# (Optional) extra system deps some nodes need
RUN apt-get update && apt-get install -y ffmpeg && rm -rf /var/lib/apt/lists/*
