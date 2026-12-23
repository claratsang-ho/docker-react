FROM node:lts-alpine AS builder
WORKDIR '/app'
COPY package.json .
RUN npm install
RUN npm install --save-dev @testing-library/react
COPY . .
RUN npm run build

FROM nginx:alpine
COPY --from=builder /app/build /usr/share/nginx/html