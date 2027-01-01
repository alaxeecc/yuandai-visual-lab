"""LoRA Manager companion. Loads in ComfyUI without altering its node graph."""
NODE_CLASS_MAPPINGS = {}
NODE_DISPLAY_NAME_MAPPINGS = {}
try:
    from server import PromptServer
except ImportError:
    PromptServer = None
if PromptServer is not None:
    from .bridge import mount
    mount(PromptServer.instance.app)

