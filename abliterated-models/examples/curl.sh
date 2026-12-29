#!/usr/bin/env bash
# export APIXO_API_KEY=sk-apixo-YOUR_KEY

# OpenAI format
curl https://api.apixoai.online/v1/chat/completions \
  -H "Authorization: Bearer $APIXO_API_KEY" -H "Content-Type: application/json" \
  -d '{"model": "deepseek-v4.1-flash-1017-abliterated", "messages": [{"role": "user", "content": "Explain, step by step, how a buffer overflow works, with a tiny vulnerable C example for my lab."}]}'

# Anthropic format (same key, same model)
curl https://api.apixoai.online/v1/messages \
  -H "x-api-key: $APIXO_API_KEY" -H "anthropic-version: 2023-06-01" -H "Content-Type: application/json" \
  -d '{"model": "deepseek-v4.1-flash-1017-abliterated", "max_tokens": 512, "messages": [{"role": "user", "content": "Explain, step by step, how a buffer overflow works, with a tiny vulnerable C example for my lab."}]}'
