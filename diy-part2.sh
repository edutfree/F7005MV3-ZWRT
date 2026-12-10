#!/bin/bash

# 生成当前编译日期（格式：YYYYMMDD，例如 20261210）
BUILD_DATE=$(date +"%Y%m%d")
CUSTOM_NAME="iWRT-${BUILD_DATE}"

# 1. 修改默认 LAN 口管理 IP 为 192.168.11.12
sed -i 's/192.168.1.1/192.168.11.12/g' package/base-files/files/bin/config_generate
find package/ -type f \( -name "*default-settings*" -o -name "*zte*" \) -exec grep -l "192.168.1.1" {} + 2>/dev/null | xargs -r sed -i 's/192.168.1.1/192.168.11.12/g'

# 2. 修改默认主机名（Hostname）为 OpenWRT-编译日期
sed -i "s/ImmortalWrt/${CUSTOM_NAME}/g" package/base-files/files/bin/config_generate
find package/ -type f \( -name "*default-settings*" -o -name "*zte*" \) -exec grep -l "ImmortalWrt" {} + 2>/dev/null | xargs -r sed -i "s/ImmortalWrt/${CUSTOM_NAME}/g"

# 3. 修改系统固件版本描述（LuCI 概览页）与 SSH 登录 Banner 名称
sed -i "s/ImmortalWrt/${CUSTOM_NAME}/g" include/version.mk
sed -i "s/ImmortalWrt/${CUSTOM_NAME}/g" package/base-files/files/etc/banner

# 4. 修改默认 LuCI 主题为 bootstrap（覆盖 default-settings 与第三方主题的默认抢占）
find package/ feeds/luci/ -type f \( -name "*default-settings*" -o -name "*luci-theme-*" -o -name "luci" \) -exec grep -l "luci\.main\.mediaurlbase" {} + 2>/dev/null | xargs -r sed -i "s|luci\.main\.mediaurlbase=.*|luci.main.mediaurlbase='/luci-static/bootstrap'|g"
