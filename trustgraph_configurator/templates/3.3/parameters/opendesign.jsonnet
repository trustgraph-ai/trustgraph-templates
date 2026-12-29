{
    "type": "string",
    "description": "LLM model to use",
    "default": "deepseek-v4.1-flash-1214",
    "enum": [
        {
            id: "deepseek-v4.1-flash-1214",
            description: "DeepSeek v4.1 Flash 1214 (reasoning, tool calling, low cost)"
        },
        {
            id: "claude-haiku-5.5",
            description: "Claude Haiku 5.5 (high-throughput, PDF/file parsing)"
        },
        {
            id: "gpt-6-luna",
            description: "GPT-6 Luna (structured extraction, file input)"
        },
        {
            id: "claude-sonnet-5.6",
            description: "Claude Sonnet 5.6 (fast, intelligent)"
        },
        {
            id: "claude-opus-5.6",
            description: "Claude Opus 5.6 (highest intelligence)"
        },
        {
            id: "gemini-4-neon",
            description: "Gemini 4 Neon (latest Google)"
        },
        {
            id: "glm-5.3-flash",
            description: "GLM-5.3 Flash (video + image + text, low cost)"
        },
        {
            id: "grok-4.7",
            description: "Grok 4.7 (xAI)"
        },
    ],
    "required": true
}
