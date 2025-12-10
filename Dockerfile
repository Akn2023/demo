FROM ubuntu:latest

MAINTAINER Hitech

# Install Nginx
RUN apt update && \
    apt install -y nginx && \
    apt clean

# Remove default Nginx page
RUN rm -rf /var/www/html/*

# Copy custom website file
COPY index.html /var/www/html/index.html

# Run nginx in foreground
CMD ["nginx", "-g", "daemon off;"]

# Expose port 80
EXPOSE 80

