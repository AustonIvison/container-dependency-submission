FROM nginx:latest

# Example Dockerfile for testing the build-and-submit workflow
COPY index.html /usr/share/nginx/html/index.html

EXPOSE 80
