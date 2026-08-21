#!/bin/bash

# ==========================================
# 1. 添加原生项目中没有的第三方软件包
# ==========================================
# 示例：克隆 OpenClash（你可以换成任何你想要的插件）
# git clone https://github.com/vernesong/OpenClash package/luci-app-openclash

# ==========================================
# 2. 强制注入 IPQ4019 无线驱动与认证组件
# 放在 make defconfig 之后执行，绝对不会被覆盖！
# ==========================================
cat >> .config <<EOF
CONFIG_PACKAGE_kmod-ath10k-ct=y
CONFIG_PACKAGE_ath10k-firmware-qca4019-ct=y
CONFIG_PACKAGE_ath10k-board-qca4019=y
CONFIG_PACKAGE_wpad-openssl=y
EOF

# ==========================================
# 3. 注入其他你想要的软件包
# ==========================================
cat >> .config <<EOF
CONFIG_PACKAGE_luci-app-openclash=y
CONFIG_PACKAGE_luci-app-adguardhome=y
CONFIG_PACKAGE_luci-app-argon-config=y
EOF

echo "=== 自定义配置和插件已成功注入 ==="
