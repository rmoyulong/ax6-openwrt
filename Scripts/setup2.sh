#公用函数
source $GITHUB_WORKSPACE/Scripts/functions.sh

./scripts/feeds update -a
./scripts/feeds install -a

rm -rf feeds/luci/applications/luci-app-homeproxy
#merge_package main https://github.com/VIKINGYFY/packages package luci-app-homeproxy
merge_package master https://github.com/1andrevich/homeproxy-hiddify package luci-app-homeproxy

rm -rf feeds/packages/net/sing-box
merge_package main https://github.com/VIKINGYFY/packages  feeds/packages/net sing-box

rm -rf feeds/packages/net/miniupnpd
merge_package main https://github.com/kiddin9/op-packages feeds/packages/net miniupnpd
rm -rf feeds/luci/applications/luci-app-upnp
merge_package main https://github.com/kiddin9/op-packages feeds/luci/applications luci-app-upnp

cd package
$GITHUB_WORKSPACE/Scripts/Packages.sh
$GITHUB_WORKSPACE/Scripts/Handles.sh