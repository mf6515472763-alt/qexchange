FROM node:22-alpine
WORKDIR /app
COPY qexchange-src.tar.gz /tmp/qexchange-src.tar.gz
RUN tar -xzf /tmp/qexchange-src.tar.gz -C /app && rm /tmp/qexchange-src.tar.gz
RUN npm install --no-audit --no-fund && npm run build
ENV NODE_ENV=production
EXPOSE 3000
CMD ["node", "server/index.mjs"]
