{
    "type": "string",
    "description": "LLM model to use",
    "default": "claude-sonnet-4-5",
    "enum": [
        {
            id: "claude-sonnet-4-5",
            description: "Claude Sonnet 4.5 (fast, intelligent)"
        },
        {
            id: "claude-opus-4",
            description: "Claude Opus 4 (highest intelligence)"
        },
        {
            id: "claude-haiku-3-5",
            description: "Claude Haiku 3.5 (fastest, cheapest)"
        },
        {
            id: "gpt-5.2",
            description: "GPT-5.2 (flagship OpenAI)"
        },
        {
            id: "gpt-4.1",
            description: "GPT-4.1 (coding + long context)"
        },
        {
            id: "gemini-2.5-pro",
            description: "Gemini 2.5 Pro (Google flagship)"
        },
        {
            id: "gemini-2.5-flash",
            description: "Gemini 2.5 Flash (fast, affordable)"
        },
    ],
    "required": true
}
