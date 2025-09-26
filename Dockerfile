FROM node:20-alpine

# Set working directory
WORKDIR /app

# Copy package.json & lockfile dulu (biar caching bagus)
COPY package*.json ./

# Install dependencies
RUN npm install

# Copy semua source code
COPY . .

# Expose port Vite (default 5173)
EXPOSE 5173

# Jalankan dev server
CMD ["npm", "run", "dev", "--", "--host"]

# FROM nginx:alpine
# COPY --from=builder /app/dist /usr/share/nginx/html
# EXPOSE 80
