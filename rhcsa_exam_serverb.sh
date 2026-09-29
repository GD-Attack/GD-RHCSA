#!/bin/bash

# writer="冼夕淳"
# time="2026-9-21"
# exam=rhcsa
# qq=3358250438
# SPDX-License-Identifier: MIT
# Copyright (c) 2026 冼夕淳
# RHCSA Practice Grader



echo "开始对第二十题进行评分..."
base=$(cat /etc/yum.repos.d/rhel_dvd.repo | grep baseurl | grep BaseOS -w)
appstream=$(cat /etc/yum.repos.d/rhel_dvd.repo | grep baseurl | grep AppStream -w)
total=$(yum repolist all | grep enabled -c)
if [ -f "/etc/yum.repos.d/rhel_dvd.repo" -a "${base}" = 'baseurl=http://content.example.com/rhel9.0/x86_64/dvd/BaseOS' -a "${appstream}" = 'baseurl=http://content.example.com/rhel9.0/x86_64/dvd/AppStream' -a "${total}" -eq 2 ];then
	score=$((score + 12))
else
        score=$((score + 0))
fi

echo "开始对第二十一题进行评分..."

lvsdf=$(lvs | grep rhel | tr -s " " | cut -d " " -f 5 | cut -c 1-3)
if [ "${lvsdf}" -ge 498 -a "${lvsdf}" -le 513 ];then
	score=$((score + 12))
else
        score=$((score + 0))
fi

echo "开始对第二十二题进行评分..."
swapis=$(swapon -s)
swapfstab=$(grep swap /etc/fstab -o | head -n 1)
lvm=$(lsblk -p | grep /dev/mapper/exam-rhel -o)
vdb1=$(lsblk -p | grep /dev/vdb1 -o)
is_swap=$(lsblk -p | grep SWAP -o)

swap_size=$(free -m | grep Swap | tr -s " " | cut -d " " -f 2)

if [ -n "${swapis}" -a "${swapfstab}" = 'swap' -a "${lvm}" = '/dev/mapper/exam-rhel' -a "${vdb1}" = '/dev/vdb1' -a "${is_swap}" = 'SWAP' -a "${swap_size}" -ge 500 -a "${swap_size}" -le 512 ];then
	score=$((score + 12))
else
	score=$((score + 0))
fi

echo "开始对第二十三题进行评分..."
lvdis=$(lvdisplay | grep Current | head -n 1 | tr -s " " | cut -d " " -f 4)
vgdis=$(vgdisplay | grep 'PE Size' | head -n 1 | tr -s " " | cut -d " " -f 4 | cut -c 1-2)
filesystem_lvm=$(blkid /dev/mapper/myvg-mylv | tr -s " " | cut -d " " -f 4 | cut -c 7-10)
fstab_lvm=$(cat /etc/fstab | grep /mnt/mydata -o)

if [ "${lvdis}" -eq 50 -a "${vgdis}" -eq 16 -a "${filesystem_lvm}" = 'ext3' -a "${fstab_lvm}" = '/mnt/mydata' ];then
	score=$((score + 12))
else
	score=$((score + 0))
fi
echo "开始对第二十四题进行评分..."
tuned_recommend=$(tuned-adm list | grep Current | cut -d " " -f 4)
if [ "${tuned_recommend}" = 'virtual-guest' ];then
	score=$((score + 12))
else
	score=$((score + 0))
fi


echo "最终的评分为: ${score}"
echo "春风得意马蹄疾，一日看尽长安花，预祝大家考试顺利，都能取得自己理想的成绩，全部上岸获得RHCE证书"
