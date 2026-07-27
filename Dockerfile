FROM denoland/deno:2.1.4 AS builder

WORKDIR /app

COPY . .

RUN deno cache --allow-scripts main.ts

FROM denoland/deno:2.1.4 AS runner

WORKDIR /app

COPY --from=builder /deno-dir /deno-dir
COPY --from=builder /app /app

EXPOSE 8080

USER deno

CMD ["deno", "run", "--allow-net", "--allow-env", "main.ts"]