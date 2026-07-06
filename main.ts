import { Hono } from "@hono/hono";

const app = new Hono();

app.get("/", (c) => c.text(`deno-hono up on :${port}\n`));

const port = Number(Deno.env.get("PORT") ?? 8000);

Deno.serve({ port }, app.fetch);

console.log(`Listening on :${port}`);
