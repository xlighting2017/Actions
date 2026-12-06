#!/bin/bash
#
# https://github.com/P3TERX/Actions-OpenWrt
# File name: diy-part2.sh
# Description: OpenWrt DIY script part 2 (After Update feeds)
#
# Copyright (c) 2019-2024 P3TERX <https://p3terx.com>
#
# This is free software, licensed under the MIT License.
# See /LICENSE for more information.
#

# Modify default IP
# sed -i 's/192.168.1.1/192.168.199.1/g' package/base-files/files/bin/config_generate

# Modify default theme
#sed -i 's/luci-theme-bootstrap/luci-theme-argon/g' feeds/luci/collections/luci/Makefile

# Modify hostname
#sed -i 's/OpenWrt/P3TERX-Router/g' package/base-files/files/bin/config_generate

# borrow some package from immortalwrt
# shallow clone without actually pull all the files
git clone --no-checkout --depth 1 https://github.com/immortalwrt/immortalwrt immortalwrt
cd immortalwrt
# sparse-checkout only certail packages
git sparse-checkout set "package/emortal/autocore" "package/emortal/cpufreq" \
"package/emortal/default-settings" "package/utils/mhz" \
"package/utils/px5g-openssl" \
"target/linux/generic/hack-6.18/312-arm64-cpuinfo-Add-model-name-in-proc-cpuinfo-for-64bit-ta.patch"
git checkout
# copy to package for further use
cp -R package/emortal/* ../package/
cp -R package/utils/mhz ../package/
cp -R package/utils/px5g-openssl ../package/
cp "target/linux/generic/hack-6.18/312-arm64-cpuinfo-Add-model-name-in-proc-cpuinfo-for-64bit-ta.patch" \
"../target/linux/generic/hack-6.18/312-arm64-cpuinfo-Add-model-name-in-proc-cpuinfo-for-64bit-ta.patch"
cp "target/linux/generic/hack-6.18/312-arm64-cpuinfo-Add-model-name-in-proc-cpuinfo-for-64bit-ta.patch" \
"../target/linux/generic/hack-7.3/312-arm64-cpuinfo-Add-model-name-in-proc-cpuinfo-for-64bit-ta.patch"
cd ..

# use 3-party mosdns
rm -Rf feeds/packages/net/mosdns
git clone --depth 1 https://github.com/xlighting2017/luci-app-mosdns -b v5 package/mosdns

# add luci-app-athena-led
rm -Rf package/emortal/luci-app-athena-led
git clone --depth 1 https://github.com/xlighting2017/JDC-AX6600-Athena-LED-Controller -b main JDC-AX6600-Athena-LED-Controller
cp -R JDC-AX6600-Athena-LED-Controller/athena-led package/
cp -R JDC-AX6600-Athena-LED-Controller/luci-app-athena-led package/

# add luci-app-qca-ppe-qos
git clone --no-checkout --depth 1 https://github.com/JuliusBairaktaris/luci -b luci-app-ppe-qos luci-app-ppe-qos
cd luci-app-ppe-qos
# sparse-checkout only certail packages
git sparse-checkout set "applications/luci-app-qca-ppe-qos"
git checkout
# copy to package for further use
cp -R applications/luci-app-qca-ppe-qos ../feeds/luci/applications/
cd ..

# # add more themes
# git clone https://github.com/itsmaiGe/luci-theme-7dollar.git feeds/luci/themes/luci-theme-7dollar
# git clone --depth 1 https://github.com/anothaDev/luci-theme-vantage luci-theme-vantage
# cp -R luci-theme-vantage/luci-theme-vantage feeds/luci/themes/
# cp -R luci-theme-vantage/luci-app-vantage feeds/luci/applications/
