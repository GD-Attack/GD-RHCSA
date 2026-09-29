#!/bin/bash

# writer="冼夕淳"
# time="2026-9-21"
# exam=rhcsa
# qq=3358250438
# SPDX-License-Identifier: MIT
# Copyright (c) 2026 冼夕淳
# RHCSA Practice Grader


echo "题目评分标准："
echo "每一题均为12分，满分288分"
echo "每一题目严格按照答案评分，错一处不得分"

read -p "是否要开始对rhcsa模拟题进行评分(YES/NO)：" YORN
YORN=$(echo ${YORN} | tr 'a-z' 'A-Z')
if [ ${YORN} = 'YES' ];then
	echo "开始对rhcsa模拟题进行评分...."
	echo "评分过程中请勿终止此评分程序，如果强行终止此程序，则会导致评分中断..."
	echo "开始对第一题进行评分..."
	score=0
	hostnamea=$(hostname)
	ipaddress=$(ifconfig | grep inet -w | tr -s " " | head -n 1 | cut -d " " -f 3)
	netmask=$(ifconfig | grep inet -w | tr -s " " | head -n 1 | cut -d " " -f 5)
	gateway=$(ip route | grep default | cut -d ' ' -f 3)
	dns=$(cat /etc/NetworkManager/system-connections/eth0.nmconnection  | grep dns | cut -c 5- | tr -d ';')
	if [ "$(hostname)" = "servera.lab.example.com" -a "${ipaddress}" = "172.25.250.10" -a "${netmask}" = "255.255.255.0" -a "${gateway}" = "172.25.250.254" -a "${dns}" = "172.25.250.254" ];then
		score=$((score + 12))
		echo "---第一题正确，满分---"

	else
		score=0
		echo "---第一题错误，不得分---"
	fi
	echo "开始对第二题进行评分..."
	base=$(cat /etc/yum.repos.d/rhel_dvd.repo | grep baseurl | grep BaseOS -w)
	appstream=$(cat /etc/yum.repos.d/rhel_dvd.repo | grep baseurl | grep AppStream -w)
	total=$(yum repolist all | grep enabled -c)
	if [ -f "/etc/yum.repos.d/rhel_dvd.repo" -a "${base}" = 'baseurl=http://content.example.com/rhel9.0/x86_64/dvd/BaseOS' -a "${appstream}" = 'baseurl=http://content.example.com/rhel9.0/x86_64/dvd/AppStream' -a "${total}" -eq 2 ];then
		score=$((score + 12))
		echo "---第二题正确，满分---"
	else
		score=$((score + 0))
		echo "---第二题错误，不得分---"
	fi
	echo "开始对第三题进行评分..."
	selinux_port=$(semanage port -l | grep -w 82 | grep -o 82)
	enabled_is=$(systemctl is-enabled httpd)
	web_test=$(curl -s http://servera:82/file1)
	if [ "${selinux_port}" -eq 82 -a "${enabled_is}" = "enabled" -a "${web_test}" = "Hello RHEL9 for file1" ];then
		score=$((score + 12))
		echo "---第三题正确，满分---"
	else
		score=$((score + 0))
		echo "---第三题错误，不得分---"
	fi
	echo "开始对第四题进行评分..."
	is_group=$(grep admins /etc/group | cut -d ":" -f 1)
	user1=$(grep harry /etc/passwd | cut -d ":" -f 1)
	user1_passwd=$(grep harry /etc/shadow | cut -d ":" -f 2)
	user1_group=$(grep harry /etc/group | grep admins | grep harry -o)

	user2=$(grep natasha /etc/passwd | cut -d ":" -f 1)
	user2_passwd=$(grep natasha /etc/shadow | cut -d ":" -f 2)
	user2_group=$(grep natasha /etc/group | grep admins | grep natasha -o)

	user3=$(grep alice /etc/passwd | cut -d ":" -f 1)
	user3_bash=$(grep alice /etc/passwd | cut -d ":" -f 7)
	user3_passwd=$(grep alice /etc/shadow | cut -d ":" -f 2)

	if [ "${is_group}" = 'admins' -a "${user1}" = 'harry' -a -n "${user1_passwd}" -a "${user1_group}" = 'harry' -a "${user2}" = 'natasha' -a -n "${user2_passwd}" -a "${user2_group}" = 'natasha' -a "${user3}" = 'alice' -a "${user3_bash}" = '/sbin/nologin' -a -n "${user3_passwd}" ];then
		score=$((score + 12))
		echo "---第四题正确，满分---"
	else
		score=$((score + 0))
		echo "---第四题错误，不得分---"
	fi
	
	echo "开始对第五题进行评分..."

	third=$(crontab -u natasha -l | tr -s " " | cut -d " " -f 1)
	fiveth=$(crontab -u natasha -l | tr -s " " | cut -d " " -f 2)
	three=$(crontab -u natasha -l | tr -s " " | cut -d " " -f 5)
	logger=$(crontab -u natasha -l | tr -s " " | cut -d " " -f 6)
	cron_This=$(crontab -u natasha -l | tr -s " " | cut -d " " -f 7 | cut -c 2-)
	cron_is=$(crontab -u natasha -l | tr -s " " | cut -d " " -f 8)
	cron_a=$(crontab -u natasha -l | tr -s " " | cut -d " " -f 9)
	cron_rhcsa=$(crontab -u natasha -l | tr -s " " | cut -d " " -f 10)
	cron_exam=$(crontab -u natasha -l | tr -s " " | cut -d " " -f 11 | cut -c 1-4)
	three_xing=$(crontab -u natasha -l | tr -s " " | cut -d " " -f 3)
	four_xing=$(crontab -u natasha -l | tr -s " " | cut -d " " -f 4)



	if [ "${third}" -eq 30 -a "${fiveth}" -eq 15 -a "${three}" -eq 3 -a "${logger}" = 'logger' -a "${cron_This}" = 'This' -a "${cron_is}" = 'is' -a "${cron_a}" = 'a' -a "${cron_rhcsa}" = 'rhcsa' -a "${cron_exam}" = 'exam' -a "${three_xing}" = '*' -a "${four_xing}" = '*' ];then
		score=$((score + 12))
		echo "---第五题正确，满分---"
	else
		score=$((score + 0))
		echo "---第五题错误，不得分---"
	fi

	echo "开始对第六题进行评分..."
	group_tools=$(ls -ld /home/tools | grep admins -o)
	sgid=$(ls -ld /home/tools | grep rws -o)
	if [ "${group_tools}" = 'admins'  -a "${sgid}" = 'rws' ];then
		score=$((score + 12))
		echo "---第六题正确，满分---"
	else
		score=$((score + 0))
		echo "---第六题错误，不得分---"
	fi

	echo "开始对第七题进行评分..."
	classroot=$(cat /etc/chrony.conf | grep 'classroom.example.com' -o)

	chronyc1="$(cat /etc/chrony.conf | grep '^server' -o)"
	chronyc2="$(cat /etc/chrony.conf | grep '^pool' -o)"
	chronyc_ip="$(chronyc sources | grep -o 172.25.254.254)"
	chronyc_addr="$(chronyc sources | grep -o classroom.example.com)"

	if [ "${chronyc1}" = 'server' -o "${chronyc2}" = 'pool' ] && [ "${chronyc_ip}" = '172.25.254.254' -o "${chronyc_addr}" = 'classroom.example.com' ] && [ "${classroot}" = 'classroom.example.com' ];then
		score=$((score + 12))
		echo "---第七题正确，满分---"
	else
		score=$((score + 0))
		echo "---第七题错误，不得分---"
	fi

	echo "开始对第八题进行评分..."
	su - remoteuser0 -c 'touch /rhome/remoteuser0/test &> /dev/null'
	remoteuser=$(df | grep /rhome/remoteuser0 -o | tail -n 1)

	if [ "${remoteuser}" = '/rhome/remoteuser0' -a -f "/rhome/remoteuser0/test" ];then
		score=$((score + 12))
		echo "---第八题正确，满分---"
	else
		score=$((score + 0))
		echo "---第八题错误，不得分---"
	fi


	echo "开始对第九题进行评分..."
	john_name="$(grep john /etc/passwd | cut -d ":" -f 1)"
	john_uid="$(grep john /etc/passwd | cut -d ":" -f 3)"
	john_passwd="$(grep john /etc/shadow | cut -d ":" -f 2)"

	if [ "${john_name}" = 'john' -a "${john_uid}" -eq 2023 -a -n "${john_passwd}" ];then
		score=$((score + 12))
		echo "---第九题正确，满分---"
	else
		score=$((score + 0))
		echo "---第九题错误，不得分---"
	fi

	echo "开始对第十题进行评分..."

	findfiles=$(ls -l /root/findfiles/john | grep /root/findfiles/john -o)
	if [ "${findfiles}" = '/root/findfiles/john' ];then
		score=$((score + 12))
		echo "---第十题正确，满分---"
	else
		score=$((score + 0))
		echo "---第十题错误，不得分---"
	fi


	echo "开始对第十一题进行评分..."

	lineno=$(cat /root/out.txt | grep "^$")
	sbin="$(grep sbin /root/out.txt -o | head -n 1)"
	if [ ! -n "${lineno}" -a "${sbin}" = 'sbin' ];then
		score=$((score + 12))
		echo "---第十一题正确，满分---"
	else
		score=$((score + 0))
		echo "---第十一题错误，不得分---"
	fi

	echo "开始对第十二题进行评分..."
	time=$(date +%F)
	tarif=$(ls /root/backup-${time}.tar.bz2)
	if [ "${tarif}" = "/root/backup-$(date +%F).tar.bz2" ];then 
		score=$((score + 12))
		echo "---第十二题正确，满分---"
	else
		score=$((score + 0))
		echo "---第十二题错误，不得分---"
	fi 

	echo "开始对第十三题进行评分..."

	podmantxt1="$(su - sashat -c 'podman images | grep localhost/modify_file -o')"
	podmantxt2="$(su - sashat -c 'podman images | grep registry.lab.example.com/ubi9-beta/ubi -o')"

	if [ "${podmantxt1}" = "localhost/modify_file" -a "${podmantxt2}" = "registry.lab.example.com/ubi9-beta/ubi" ];then
		score=$((score + 12))
		echo "---第十三题正确，满分---"
	else
		score=$((score + 0))
		echo "---第十三题错误，不得分---"
	fi

	echo "开始对第十四题进行评分..."
	pdf=$(ls -l /opt/pdf | grep pdf -o | head -n 1)
	if [ "${pdf}" = 'pdf' ];then
		score=$((score + 12))
		echo "---第十四题正确，满分---"
	else
		score=$((score + 0))
		echo "---第十四题错误，不得分---"
	fi

	echo "开始对第十五题进行评分..."
	sudovi=$(su - harry -c "sudo -l | tail -n 1 | grep NOPASSWD -o")
	if [ "${sudovi}" = 'NOPASSWD' ];then
		score=$((score + 12))
		echo "---第十五题正确，满分---"
	else
		score=$((score + 0))
		echo "---第十五题错误，不得分---"
	fi

	echo "开始对第十六题进行评分..."

	loginpass=$(cat /etc/login.defs | grep '^PASS_MAX_DAYS')
	if [ "${loginpass}" = 'PASS_MAX_DAYS	20' ];then
		score=$((score + 12))
		echo "---第十六题正确，满分---"
	else
		score=$((score + 0))
		echo "---第十六题错误，不得分---"
	fi


	echo "开始对第十七题进行评分..."
	ps_ps=$(cat /usr/local/bin/exam_sysinfo | grep ps -o)
	ps_line=$(cat /usr/local/bin/exam_sysinfo | grep ps | grep user,pid,vsz,rss,%cpu -o)
	ps_sort=$(cat /usr/local/bin/exam_sysinfo | grep ps | grep 'sort=%cpu' -o)

	if [ "${ps_ps}" = 'ps' -a "${ps_line}" = 'user,pid,vsz,rss,%cpu' -a "${ps_sort}" = 'sort=%cpu' ];then
		score=$((score + 12))
		echo "---第十七题正确，满分---"
	else
		score=$((score + 0))
		echo "---第十七题错误，不得分---"
	fi


	echo "开始对第十八题进行评分..."
	this=$(su - sashat -c 'grep "This is a rhcsa exam" /home/sashat/syslog/messages | grep This -o -w')
	is=$(su - sashat -c 'grep "This is a rhcsa exam" /home/sashat/syslog/messages | grep is -o -w')
	a=$(su - sashat -c 'grep "This is a rhcsa exam" /home/sashat/syslog/messages | grep a -o -w')
	rhcsa=$(su - sashat -c 'grep "This is a rhcsa exam" /home/sashat/syslog/messages | grep rhcsa -o -w')
	exam=$(su - sashat -c 'grep "This is a rhcsa exam" /home/sashat/syslog/messages | grep exam -o -w')


	if [ "${this}" = 'This' -a "${is}" = 'is' -a "${a}" = 'a' -a "${rhcsa}" = 'rhcsa' -a "${exam}" = 'exam' ];then
		score=$((score + 12))
		echo "---第十八题正确，满分---"
	else
		score=$((score + 0))
		echo "---第十八题错误，不得分---"

	fi

	echo "开始对第十九题进行评分...."
	echo "十九题为重置root密码题"
	read -p "您的serverb.lab.example.com主机上root密码是否重置成功(YES/NO)：" pass_serverb
	serverb_passwd=$(echo ${pass_serverb} | tr 'a-z' 'A-Z')
	if [ ${serverb_passwd} = 'YES' ];then
		echo "继续向下评分..."
		score=$((score + 12))


	else
		echo "您的密码重置失败，评分结束..."
		score=$((score + 0))
		echo "最终的评分为: ${score}"
		exit 0

	fi




	echo "最终的评分为: ${score}"

	


else
	echo "退出rhcsa评分程序..."
	exit 0
fi

