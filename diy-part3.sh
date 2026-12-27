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
echo "修改banner成功";
echo -e '''
src-git helloworld https://github.com/fw876/helloworld.git
src-git kenzo https://github.com/kenzok8/openwrt-packages
src-git small https://github.com/kenzok8/small
src-git passwall_packages https://github.com/Openwrt-Passwall/openwrt-passwall-packages.git;main
src-git passwall_luci https://github.com/Openwrt-Passwall/openwrt-passwall.git;main
src-git bandix https://github.com/timsaya/luci-app-bandix.git
src-git bandixlib https://github.com/timsaya/openwrt-bandix.git
src-git packages https://github.com/immortalwrt/packages.git
src-git luci https://github.com/immortalwrt/luci.git
src-git routing https://github.com/openwrt/routing.git
src-git telephony https://github.com/openwrt/telephony.git
src-git video https://github.com/openwrt/video.git
#src-git targets https://github.com/openwrt/targets.git
#src-git oldpackages http://git.openwrt.org/packages.git
#src-link custom /usr/src/openwrt/custom-feed
''' > feeds.conf.default
./scripts/feeds update -a && rm -rf feeds/luci/applications/luci-app-mosdns
rm -rf feeds/smpackage/{base-files,dnsmasq,firewall*,fullconenat,libnftnl,nftables,ppp,opkg,ucl,upx,vsftpd*,miniupnpd-iptables,wireless-regdb}
rm -rf feeds/packages/lang/golang
git clone https://github.com/kenzok8/golang -b 1.27 feeds/packages/lang/golang
echo "配置插件仓库源成功";
./scripts/feeds update -a;./scripts/feeds install -a;

