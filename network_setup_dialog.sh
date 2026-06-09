#!/bin/bash

# 1. 호스트명
dialog --inputbox "호스트명 입력하세요" 8 40 2> /tmp/hostname
HOSTNAME_VAL=$(cat /tmp/hostname)

# 2. 인터페이스
dialog --inputbox "인터페이스 입력하세요 (예: ens33)" 8 40 2> /tmp/iface
IFACE=$(cat /tmp/iface)

# 3. static / dhcp 선택
dialog --menu "IP 방식 선택" 10 40 2 \
  "static" "직접 입력" \
  "dhcp"   "자동 할당" 2> /tmp/proto
BOOT_PROTO=$(cat /tmp/proto)

# 4. static이면 IP, Prefix, Gateway 입력
if [ "$BOOT_PROTO" == "static" ]; then
  dialog --inputbox "IP 주소 입력하세요" 8 40 2> /tmp/ip
  IP=$(cat /tmp/ip)

  dialog --inputbox "Prefix 입력하세요 (예: 24)" 8 40 2> /tmp/prefix
  PREFIX=$(cat /tmp/prefix)

  dialog --inputbox "Gateway 입력하세요" 8 40 2> /tmp/gw
  GW=$(cat /tmp/gw)
fi

# 5. DNS
dialog --inputbox "DNS 입력하세요 (예: 8.8.8.8,8.8.4.4)" 8 50 2> /tmp/dns
DNS_RAW=$(cat /tmp/dns)

# 6. 확인
dialog --yesno "설정을 저장할까요?\n\nHostname: $HOSTNAME_VAL\nInterface: $IFACE\nProto: $BOOT_PROTO\nIP: $IP\nPrefix: $PREFIX\nGateway: $GW\nDNS: $DNS_RAW" 15 50

if [ $? -eq 0 ]; then
  mkdir -p vars

  cat > vars/network_vars.yml << YAML
---
target_hostname: "${HOSTNAME_VAL}"
network_interface: "${IFACE}"
boot_proto: "${BOOT_PROTO}"
ip_address: "${IP}"
prefix: ${PREFIX}
gateway: "${GW}"
dns_servers:
$(echo $DNS_RAW | tr ',' '\n' | sed 's/^/  - "/' | sed 's/$/"/')
apply_network: true
YAML

  clear
  echo "vars/network_vars.yml 생성 완료!"
  cat vars/network_vars.yml
  echo ""
  echo "Ansible 플레이북 실행 중..."
  ansible-playbook ~/network_setup/set_network.yml
fi
