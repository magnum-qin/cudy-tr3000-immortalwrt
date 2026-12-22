#!/bin/bash
# Description: OpenWrt DIY script part 1 (Before Update feeds)

# Add Nikki (Mihomo transparent proxy) official feed
echo 'src-git nikki https://github.com/nikkinikki-org/OpenWrt-nikki.git;main' >> feeds.conf.default
