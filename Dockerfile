# =============================================
# PagePost Book Shop Delivery — Dockerfile
# Serves static HTML/CSS via nginx:alpine
# =============================================

FROM nginx:alpine

# Remove default nginx static assets
RUN rm -rf /usr/share/nginx/html/*

# Copy app files into nginx web root
COPY app/ /usr/share/nginx/html/

# Copy custom nginx config (optional, uses default if not present)
# COPY nginx.conf /etc/nginx/nginx.conf

# Expose port 80
EXPOSE 80

# Start nginx in foreground (required for Docker)
CMD ["nginx", "-g", "daemon off;"]
