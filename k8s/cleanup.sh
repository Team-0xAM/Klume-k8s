#!/bin/bash

echo "======================================"
echo " KLUME - Kubernetes 리소스 삭제"
echo "======================================"
echo ""

read -p "모든 리소스를 삭제하시겠습니까? (y/N): " confirm
if [[ $confirm != [yY] && $confirm != [yY][eE][sS] ]]; then
    echo "취소되었습니다."
    exit 0
fi

echo ""
echo "1. Ingress 삭제 중..."
kubectl delete -f klume-ingress.yml --ignore-not-found=true
echo ""

echo "2. Frontend 리소스 삭제 중..."
kubectl delete -f klume-frontend-service.yml --ignore-not-found=true
kubectl delete -f klume-frontend-deploy.yml --ignore-not-found=true
echo ""

echo "3. Backend 리소스 삭제 중..."
kubectl delete -f klume-backend-service.yml --ignore-not-found=true
kubectl delete -f klume-backend-deploy.yml --ignore-not-found=true
echo ""

echo "4. Redis 리소스 삭제 중..."
kubectl delete -f redis-service.yml --ignore-not-found=true
kubectl delete -f redis-deploy.yml --ignore-not-found=true
echo ""

echo "5. Secret 삭제 중..."
kubectl delete -f klume-secret.yml --ignore-not-found=true
echo ""

echo "======================================"
echo "삭제 완료!"
echo "======================================"
echo ""

echo "남은 리소스 확인:"
kubectl get pods 
echo ""
kubectl get svc 
echo ""
kubectl get ingress 
echo ""

echo "모든 리소스가 삭제되었습니다."
