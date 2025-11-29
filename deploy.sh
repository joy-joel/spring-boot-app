#!/bin/bash
# Configuration
DOCKER_IMAGE="your-dockerhub-username/spring-boot-app:latest"
CONTAINER_NAME="spring-boot-app"
PORT=8080
echo "Starting deployment..."
# Stop and remove existing container
echo "Stopping existing container..."
docker stop $CONTAINER_NAME 2>/dev/null || true
docker rm $CONTAINER_NAME 2>/dev/null || true
# Remove old image to ensure we get the latest
echo "Removing old image..."
docker rmi $DOCKER_IMAGE 2>/dev/null || true
# Pull latest image
echo "Pulling latest image..."
docker pull $DOCKER_IMAGE
# Run new container
echo "Starting new container..."
docker run -d \
  --name $CONTAINER_NAME \
  --restart unless-stopped \
  -p $PORT:8080 \
  $DOCKER_IMAGE
# Check if container is running
sleep 5
if docker ps | grep -q $CONTAINER_NAME; then
  echo "Deployment successful!"
  docker logs --tail 50 $CONTAINER_NAME
else
  echo "Deployment failed!"
  docker logs --tail 50 $CONTAINER_NAME
  exit 1
fi
