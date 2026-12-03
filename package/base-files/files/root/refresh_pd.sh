#!/bin/sh
# 仅重启 DHCPv6 客户端 odhcp6c，刷新 IPv6，不影响 IPv4
IFACE="4_1v6"
LOG_TAG="IPv6-Refresh"

if [ -z "$(pidof odhcp6c)" ]; then
    logger -t "$LOG_TAG" "odhcp6c 未运行，重启接口 $IFACE"
    ubus call network.interface.$IFACE down
    sleep 2
    ubus call network.interface.$IFACE up
    exit 0
fi

kill -TERM $(pidof odhcp6c)
sleep 3

if [ -z "$(pidof odhcp6c)" ]; then
    logger -t "$LOG_TAG" "odhcp6c 未自动拉起，重启接口 $IFACE"
    ubus call network.interface.$IFACE down
    sleep 2
    ubus call network.interface.$IFACE up
else
    logger -t "$LOG_TAG" "odhcp6c 已重新启动，DHCPv6 刷新完成"
fi
