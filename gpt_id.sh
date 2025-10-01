#!/bin/bash

# Check if the required arguments are provided
if [ "$#" -ne 2 ]; then
    echo "Usage: $0 --prompt <prompt_file>"
    exit 1
fi

# Extract the prompt file argument
PROMPT_FILE=$2

# Set the OpenAI API key directly in the script
OPENAI_API_KEY=""  # Replace this with your actual API key


# Check if the prompt file exists and is readable
if [ ! -f "$PROMPT_FILE" ]; then
    echo "Prompt file not found: $PROMPT_FILE"
    exit 1
fi

# Read the prompt from the prompt file
PROMPT=$(cat "$PROMPT_FILE")

# Read the input from stdin
USER_CONTENT=$(cat)

# Prepare the JSON payload
JSON_PAYLOAD=$(jq -n --arg prompt "$PROMPT" --arg input "$USER_CONTENT" '{
    model: "gpt-4o-mini",
    messages: [
        {"role": "system", "content": $prompt},
        {"role": "user", "content": $input}
    ],
    temperature: 0.0
}')

# Send the request to the API
# RESPONSE=$(curl -s https://demo.voapi.top/v1/chat/completions \
RESPONSE=$(curl -s https://api.ai-gaochao.cn/v1/chat/completions \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer $OPENAI_API_KEY" \
  -d "$JSON_PAYLOAD")

# Extract the response content
RESPONSE_CONTENT=$(echo "$RESPONSE" | jq -r '.choices[0].message.content')

# Output the response
echo "$RESPONSE_CONTENT"

