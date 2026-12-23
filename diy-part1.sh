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
#sed -i '1i src-git kenzo https://github.com/kenzok8/openwrt-packages' feeds.conf.default
#sed -i '2i src-git small https://github.com/kenzok8/small' feeds.conf.default
#sed -i '3i src-git passwall_packages https://github.com/Openwrt-Passwall/openwrt-passwall-packages.git;main' feeds.conf.default
#sed -i '4i src-git passwall_luci https://github.com/Openwrt-Passwall/openwrt-passwall.git;main' feeds.conf.default
#echo "src-git helloworld https://github.com/fw876/helloworld.git" >> "feeds.conf.default"
#sed -i '5i src-git bandix https://github.com/timsaya/luci-app-bandix.git' feeds.conf.default
#sed -i '6i src-git bandixlib https://github.com/timsaya/openwrt-bandix.git' feeds.conf.default
./scripts/feeds update -a && rm -rf feeds/luci/applications/luci-app-mosdns
#rm -rf feeds/packages/net/{alist,adguardhome,mosdns,xray*,v2ray*,v2ray*,sing*,smartdns}
#rm -rf feeds/packages/utils/v2dat
#rm -rf feeds/small/luci-app-passwall*
rm -rf feeds/smpackage/{base-files,dnsmasq,firewall*,fullconenat,libnftnl,nftables,ppp,opkg,ucl,upx,vsftpd*,miniupnpd-iptables,wireless-regdb}
rm -rf feeds/packages/lang/golang
git clone https://github.com/kenzok8/golang -b 1.27 feeds/packages/lang/golang
echo "配置插件仓库源成功";
./scripts/feeds update -a;./scripts/feeds install -a;
echo "重新更新并安装依赖文件";
