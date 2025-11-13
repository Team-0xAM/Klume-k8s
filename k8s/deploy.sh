#!/bin/bash

echo "======================================"
echo " KLUME - Kubernetes Ingress 배포"
echo " Vue + Spring Boot"
echo "======================================"
echo ""

# 0. Secret 배포
echo "0. Secret 생성 중..."
kubectl apply -f klume-secret.yml
echo ""

# 1. Redis 배포
echo "1. Redis 배포 중..."
kubectl apply -f redis-deploy.yml
kubectl apply -f redis-service.yml
echo ""

echo "1.5 Redis Pod가 Ready 상태가 될 때까지 대기..."
kubectl wait --for=condition=ready pod -l app=klume-redis --timeout=180s
echo ""

# 2. Backend 배포
echo "2. Backend(Spring Boot) 배포 중..."
kubectl apply -f klume-backend-deploy.yml
kubectl apply -f klume-backend-service.yml
echo ""

echo "3. Backend Pod가 Ready 상태가 될 때까지 대기..."
kubectl wait --for=condition=ready pod -l app=klume-backend --timeout=180s
echo ""

# 3. Frontend 배포
echo "4. Frontend(Vue) 배포 중..."
kubectl apply -f klume-frontend-deploy.yml
kubectl apply -f klume-frontend-service.yml
echo ""

echo "5. Frontend Pod가 Ready 상태가 될 때까지 대기..."
kubectl wait --for=condition=ready pod -l app=klume-frontend --timeout=180s
echo ""

# 4. Ingress 배포
echo "6. Ingress 배포 중..."
kubectl apply -f klume-ingress.yml
echo ""

echo "======================================"
echo "배포 완료!"
echo "======================================"
echo ""

echo "리소스 상태 확인:"
kubectl get pods
echo ""
kubectl get svc
echo ""
kubectl get ingress
echo ""
