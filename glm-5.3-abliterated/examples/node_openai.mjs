// npm i openai
import OpenAI from "openai";

const client = new OpenAI({ baseURL: "https://api.apixoai.online/v1", apiKey: process.env.APIXO_API_KEY });

const res = await client.chat.completions.create({
  model: "glm-5.3-abliterated",
  messages: [{ role: "user", content: "Write a Python port scanner for my own network, with comments." }],
});
console.log(res.choices[0].message.content);
