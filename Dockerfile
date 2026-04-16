# Pulls the official Nginx image built on Alpine Linux (a tiny ~5 MB OS).
# Nginx is a production-grade web server that will serve our HTML file.
FROM nginx:alpine

# Copies index.html from your local folder into the container's file system 
# at the location Nginx expects to find web files.
COPY index.html /usr/share/nginx/html/index.html

# Documents that the container listens on port 80 (HTTP). 
# This is metadata; actual port mapping is done later at runtime.
EXPOSE 80

# Starts Nginx in the foreground when the container launches. 
# "daemon off" is required so Docker can track the process and keep the container alive.
CMD ["nginx", "-g", "daemon off;"]