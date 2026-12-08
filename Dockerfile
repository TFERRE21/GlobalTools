FROM node:20-alpine
WORKDIR /app
ENV NODE_ENV=production
ENV PORT=3000
ENV CORE_PORT=3001
ENV PUBLIC_SITE_URL=https://oolivo.com.br
COPY package.json ./
COPY . .
RUN mkdir -p /var/lib/globaltools/seo
EXPOSE 3000
VOLUME ["/var/lib/globaltools"]
HEALTHCHECK --interval=30s --timeout=5s --start-period=45s --retries=3 CMD node -e 'const r=require("http").get({host:"127.0.0.1",port:Number(process.env.PORT||3000),path:"/healthz",timeout:4000},s=>{s.resume();process.exit(s.statusCode===200?0:1)});r.on("timeout",()=>r.destroy());r.on("error",()=>process.exit(1));'
CMD ["npm", "start"]
