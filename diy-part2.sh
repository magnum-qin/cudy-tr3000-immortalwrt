#!/bin/bash
# Description: OpenWrt DIY script part 2 (After Update feeds)

# 1. Modify default IP to 192.168.10.1
sed -i 's/192.168.1.1/192.168.10.1/g' package/base-files/files/bin/config_generate

# 2. Modify default hostname
sed -i 's/ImmortalWrt/Cudy-TR3000/g' package/base-files/files/bin/config_generate

# 3. Enable WED (Wireless Ethernet Dispatch) via modprobe.d to avoid file collision with kmod-mt7915e
mkdir -p package/base-files/files/etc/modprobe.d
echo "options mt7915e wed_enable=Y" > package/base-files/files/etc/modprobe.d/mt7915e.conf

# 4. First-boot UCI defaults (prefix 999 ensures execution AFTER 30-luci-theme-maofan, 30_luci-theme-argon, and 99-default-settings)
mkdir -p package/base-files/files/etc/uci-defaults
cat << 'EOF' > package/base-files/files/etc/uci-defaults/999-custom-settings
# Set MaoFan as default active LuCI theme
uci -q set luci.themes.Maofan='/luci-static/maofan'
uci set luci.main.mediaurlbase='/luci-static/maofan'
uci commit luci

# Enable passwordless root login for TTYD
uci -q set ttyd.@ttyd[0].command='/bin/login -f root'
uci commit ttyd

# Ensure WED parameter is present if mt7915e module file exists
[ -f /etc/modules.d/mt7915e ] && (grep -q "wed_enable=Y" /etc/modules.d/mt7915e || echo "options mt7915e wed_enable=Y" >> /etc/modules.d/mt7915e)

exit 0
EOF
chmod +x package/base-files/files/etc/uci-defaults/999-custom-settings

# 5. Integrate MaoFan theme & dashboard packages per upstream README
rm -rf /tmp/luci-theme-maofan package/maofan
git clone --depth=1 https://github.com/huladabang/luci-theme-maofan.git /tmp/luci-theme-maofan
mkdir -p package/maofan
cp -rf /tmp/luci-theme-maofan/packages/* package/maofan/
rm -rf /tmp/luci-theme-maofan

# 6. Clear buildroot package metadata cache so make defconfig indexes newly copied package/maofan/*
rm -rf tmp
