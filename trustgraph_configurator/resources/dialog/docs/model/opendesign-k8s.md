## OpenDesign Router Provider

[OpenDesign Router](https://go.open-design.ai/?utm_source=affiliate&utm_medium=creator&utm_campaign=affiliate_evergreen&utm_content=aff_085&ref=392391c580c14b2f903def38499c04ed) (built by the [OpenDesign](https://github.com/nexu-io/open-design) open-source team, 100K+ GitHub stars) provides an OpenAI-compatible unified API gateway giving TrustGraph access to 100+ text, reasoning, and multimodal models (including Claude, GPT, Gemini, DeepSeek, Qwen, and more) with a single API key.

### Get an API Key

1. Sign up on [OpenDesign Router](https://go.open-design.ai/?utm_source=affiliate&utm_medium=creator&utm_campaign=affiliate_evergreen&utm_content=aff_085&ref=392391c580c14b2f903def38499c04ed) (TrustGraph users receive an extra Reset Card on their first payment).
2. Generate an API key in your dashboard.

### Configuration

Provide the API key in a Kubernetes secret.

```bash
kubectl -n {{namespace}} create secret \
    generic opendesign-credentials \
    --from-literal=opendesign-key=OPENDESIGN-API-KEY-HERE
```
