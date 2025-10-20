#!/bin/bash
# 博客完整备份脚本

BACKUP_DIR="/root/blog_backups"
DATE=$(date +%Y%m%d_%H%M%S)

echo "开始备份博客 $(date)"

# 创建备份目录
mkdir -p $BACKUP_DIR/$DATE

# 备份MySQL数据库
mysqldump -u wpuser -p'wppassword123' wordpress > $BACKUP_DIR/$DATE/wordpress_db.sql

# 备份WordPress文件
sudo tar -czf $BACKUP_DIR/$DATE/wordpress_files.tar.gz /var/www/html/blog/

# 备份Apache配置
sudo tar -czf $BACKUP_DIR/$DATE/apache_config.tar.gz /etc/apache2/

echo "备份完成: $BACKUP_DIR/$DATE"
echo "文件大小: $(du -sh $BACKUP_DIR/$DATE)"
