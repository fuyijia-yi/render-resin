FROM ghcr.io/resinat/resin:latest
COPY --from=cloudflare/cloudflared:latest /usr/local/bin/cloudflared /usr/local/bin/cloudflared
RUN chmod +x /usr/local/bin/cloudflared
ENV CF_TOKEN=your_token
ENV RESIN_PORT=2260
EXPOSE 2260
CMD cloudflared tunnel --no-autoupdate run --token $CF_TOKEN