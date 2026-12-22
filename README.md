# Cudy TR3000 ImmortalWrt 25.12 自动云编译

本项目基于 GitHub Actions 自动化编译适用于 **Cudy TR3000 v1 (`cudy_tr3000-v1-ubootmod`，112M UBI 大分区布局，MediaTek MT7981 / Filogic 820)** 的 **ImmortalWrt `openwrt-25.12`** 固件。

## 固件特性
* **基础分支与安全修复**：基于 ImmortalWrt `openwrt-25.12` 稳定分支，已包含 `uhttpd` CVSS 9.8 严重漏洞修复（`93b05e0b`）。
* **默认管理 IP**：`192.168.10.1`（主机名：`Cudy-TR3000`）
* **默认主题与监控**：
  * 默认激活 **MaoFan（猫饭）** 极简主题与家庭网络仪表盘（`luci-theme-maofan` + `luci-app-maofan` + `maofan-data` + `maofan-stun`）
  * 预置 **`nlbwmon`** 配合 MaoFan 展示单设备实时速率与流量统计
  * 保留 **Argon 主题**（`luci-theme-argon`）作为备用，可随时切换
* **代理方案**：
  * 集成 **Nikki**（`nikki` + `mihomo-meta` + `luci-app-nikki` + `luci-i18n-nikki-zh-cn`）作为唯一代理套件（已移除 HomeProxy、Passwall、Sing-box）
* **硬件级加速**：
  * **firewall4 原生 HWNAT 硬件流控加速**（`kmod-nft-offload`）
  * **WED (Wireless Ethernet Dispatch)** 硬件无线调度直传（`/etc/modprobe.d/mt7915e.conf` 注入 `wed_enable=Y`）
  * **BBR 拥塞控制**（`kmod-tcp-bbr`）
* **实用工具与优化**：
  * 免密直达 **TTYD 网页终端**、`htop`、UPnP、定时重启（`autoreboot`）
  * 开启 **zRAM Swap 内存压缩**，保障高并发代理下稳定运行
