#!/bin/bash
# 博客系统健康检查脚本

echo "=== 博客系统健康检查 $(date) ==="

# 检查服务状态
echo "1. 检查Apache服务..."
sudo systemctl is-active apache2 > /dev/null && echo "✅ Apache运行正常" || echo "❌ Apache服务异常"

echo "2. 检查MySQL服务..."
sudo systemctl is-active mysql > /dev/null && echo "✅ MySQL运行正常" || echo "❌ MySQL服务异常"

# 检查端口监听
echo "3. 检查端口监听..."
netstat -tuln | grep :80 > /dev/null && echo "✅ 80端口监听正常" || echo "❌ 80端口未监听"

# 检查网页可访问性
echo "4. 检查网页访问..."
curl -s http://localhost/blog > /dev/null && echo "✅ 网页可正常访问" || echo "❌ 网页访问失败"

# 检查磁盘空间
echo "5. 检查磁盘空间..."
df -h / | tail -1 | awk '{print "磁盘使用率: " $5}'

echo "=== 检查完成 ==="
