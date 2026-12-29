// npm i openai
import OpenAI from "openai";

const client = new OpenAI({ baseURL: "https://api.apixoai.online/v1", apiKey: process.env.APIXO_API_KEY });

const res = await client.chat.completions.create({
  model: "deepseek-v4.1-flash-1017-abliterated",
  messages: [{ role: "user", content: "Explain, step by step, how a buffer overflow works, with a tiny vulnerable C example for my lab." }],
});
console.log(res.choices[0].message.content);
