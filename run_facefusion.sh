#!/bin/bash

# FaceFusion with LocalTunnel Setup Script
# Version: 3.3.2
# Mode: GPU-optimized (fallback to CPU if GPU unavailable)

cd /workspaces/codespaces-blank/facefusion

echo "=========================================="
echo "FaceFusion 3.3.2 - Khởi chạy với LocalTunnel"
echo "=========================================="

# Export GPU settings (nếu có GPU)
export FACEFUSION_GPU_DEVICE=0
export OMP_NUM_THREADS=1

# Khởi chạy FaceFusion server
echo "▶ Khởi động FaceFusion Web Server..."
python3 facefusion.py run-web \
    --headless \
    --port 7860 \
    --output-video-quality 85 &

FACEFUSION_PID=$!
echo "✓ FaceFusion PID: $FACEFUSION_PID"

# Chờ server khởi động
sleep 5

# Kiểm tra server
echo ""
echo "▶ Kiểm tra server..."
if curl -s http://localhost:7860 > /dev/null 2>&1; then
    echo "✓ FaceFusion server chạy thành công!"
else
    echo "⚠ Server chưa sẵn sàng, chờ thêm..."
    sleep 5
fi

# Khởi chạy LocalTunnel
echo ""
echo "▶ Khởi động LocalTunnel..."
echo "=========================================="
lt --port 7860 --print-requests

# Cleanup
trap "kill $FACEFUSION_PID" EXIT
