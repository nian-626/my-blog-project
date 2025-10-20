#!/bin/bash
# 简易监控面板

while true; do
    clear
    echo "=== 博客系统实时监控 ==="
    echo "时间: $(date)"
    echo "运行时间: $(uptime -p)"
    echo
    echo "CPU使用率: $(top -bn1 | grep "Cpu(s)" | awk '{print $2}')%"
    echo "内存使用: $(free -h | grep Mem | awk '{print $3"/"$2}')"
    echo "磁盘使用: $(df -h / | tail -1 | awk '{print $5}')"
    echo
    echo "Apache进程数: $(ps aux | grep apache2 | grep -v grep | wc -l)"
    echo "MySQL进程数: $(ps aux | grep mysql | grep -v grep | wc -l)"
    echo
    echo "最近访问日志:"
    sudo tail -5 /var/log/apache2/access.log
    sleep 5
done
