#sed -i 's/192.168.1.1/192.168.100.111/g' package/base-files/files/bin/config_generate;
#echo "修改路由器地址成功"
sed -i '1c root:$1$aS8uqI7w$HiE5HtDj99NqkC06Afpft1:18897:0:99999:7:::' package/base-files/files/etc/shadow;
echo "修改root密码成功"
echo -e '''
t

   ██████    ██                           ████      ████ 
  ██░░░░██  ░██                          █░░░ █    █░░░██
 ██    ░░  ██████  ██████   ██████      ░    ░█   ░█  █░█
░██       ░░░██░  ██░░░░██ ██░░░░          ███    ░█ █ ░█
░██         ░██  ░██   ░██░░█████         █░░     ░██  ░█
░░██    ██  ░██  ░██   ░██ ░░░░░██       █      ██░█   ░█
 ░░██████   ░░██ ░░██████  ██████  █████░██████░██░ ████ 
  ░░░░░░     ░░   ░░░░░░  ░░░░░░  ░░░░░ ░░░░░░ ░░  ░░░░  

 -----------------------------------------------------
 %D %V, %C
 -----------------------------------------------------


''' > package/base-files/files/etc/banner;
echo "修改banner成功"


echo -e '''
src-git-full packages https://git.openwrt.org/feed/packages.git
src-git-full luci https://git.openwrt.org/project/luci.git
src-git-full routing https://git.openwrt.org/feed/routing.git
src-git-full telephony https://git.openwrt.org/feed/telephony.git
src-git kenzo https://github.com/kenzok8/openwrt-packages
src-git small https://github.com/kenzok8/small
src-git openwrt_frp https://github.com/kuoruan/openwrt-frp.git
src-git openwrt_packtow https://github.com/kiddin9/openwrt-packages.git
src-git passwall_packages https://github.com/xiaorouji/openwrt-passwall-packages.git;main
src-git passwall https://github.com/xiaorouji/openwrt-passwall.git;main
''' > feeds.conf.default;
echo "修改app源成功";

#修改内核版本号
sed -i 's/KERNEL_PATCHVER:=5.15/KERNEL_PATCHVER:=6.1/g' target/linux/x86/Makefile
echo "修改内核版本成功";
########### 更新lean的内置的smartdns版本 ###########
sed -i 's/1.2023.42/1.2023.43/g' feeds/packages/net/smartdns/Makefile
sed -i 's/ed102cda03c56e9c63040d33d4a391b56491493e/60a3719ec739be2cc1e11724ac049b09a75059cb/g' feeds/packages/net/smartdns/Makefile
sed -i 's/^PKG_MIRROR_HASH/#&/' feeds/packages/net/smartdns/Makefile

########### 安装smartdns（必选）###########
git clone -b lede https://github.com/pymumu/luci-app-smartdns.git package/luci-app-smartdns

#./scripts/feeds update -a && ./scripts/feeds install -a;
#VBoxManage convertfromraw --format VDI openwrt-*.img openwrt.vdi
