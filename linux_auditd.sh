#!/bin/bash


## requirement
# Set permission execution for script
# $ sudo chmod +x *.sh
# Convert Windows-style line endings to Unix-style
# $ sudo sed -i 's/\r$//' *.sh
# Run script install with root permission
# $ sudo ./linux_auditd.sh

# Convert Windows-style line endings to Unix-style
sed -i 's/\r$//' conf/*.rules
sed -i 's/\r$//' conf/*.conf

## define variable
# OS version
OS_TYPE=""
OS_VER=""
OS_VER_SPEC=""
SYSLOG_TYPE=""
AUDITD_VER=""
AUDITD_VER_SPEC=""

# siem
siem_ip=10.11.111.121
siem_solution=QRADAR   # RSA

# config file
AUDITD_RULES_CENTOS_BUILD_FILE=conf/centos_audit.rules
AUDITD_RULES_CENTOS_V4_BUILD_FILE=conf/centos4_audit.rules
AUDITD_RULES_CENTOS_V6_BUILD_FILE=conf/centos6_audit.rules
AUDITD_RULES_RHEL_V6_BUILD_FILE=conf/rhel6_audit.rules

AUDITD_RULES_FEDORA_V20_BUILD_FILE=conf/fedora20_audit.rules
AUDITD_RULES_SUSE_V12_BUILD_FILE=conf/suse12_audit.rules
AUDITD_RULES_SUSE_V12SP5_BUILD_FILE=conf/suse12_sp5_audit.rules

RSYSLOG_AUDITD_CONF_BUILD_FILE=conf/rsyslog_auditd.conf
RSYSLOG_AUDITD_CONF_V6_BUILD_FILE=conf/rsyslog6_auditd.conf
SYSLOGNG_AUDITD_CONF_BUILD_FILE=conf/syslogng_auditd.conf

SELINUX_RSYSLOG_POLICY_CONF_BUILD_FILE=conf/selinux_rsyslog/rsyslog.pp
SELINUX_RSYSLOG_POLICY_CONF_V6_BUILD_FILE=conf/selinux_rsyslog6/rsyslog.pp

AUDITD_RULES_UBUNTU_BUILD_FILE=conf/ubuntu_audit.rules
AUDITD_RULES_UBUNTU_V16_BUILD_FILE=conf/ubuntu16_18_audit.rules
AUDITD_RULES_UBUNTU_V18_BUILD_FILE=conf/ubuntu16_18_audit.rules

# auditd parameter config
AUDITD_MAX_SIZE_LOG_FILE=256    # 256 MB
AUDITD_MAX_NUM_LOG_FILE=5		# 5 files
AUDITD_LOG_FORMAT=ENRICHED
AUDITD_MAX_LOG_FILE_ACTION=ROTATE
AUDITD_DISK_FULL_ACTION=SUSPEND

AUDITD_QDEPTH=1200

# upgrade ubuntu 16.04
UBUNTU_V16_LIBAUDIT_COMMON_INSTALL_DEB_FILE=setup/ubuntu16/libaudit-common_2.8.2-1ubuntu1.1_all.deb
UBUNTU_V16_LIBAUDIT_INSTALL_DEB_FILE=setup/ubuntu16/libaudit1_2.8.2-1ubuntu1.1_amd64.deb
UBUNTU_V16_LIBAUPARSE_INSTALL_DEB_FILE=setup/ubuntu16/libauparse0_2.8.2-1ubuntu1.1_amd64.deb
UBUNTU_V16_LSB_BASE_INSTALL_DEB_FILE=setup/ubuntu16/lsb-base_9.20170808ubuntu1_all.deb

# upgrade ubuntu 18.04
UBUNTU_V18_LIBAUDIT_COMMON_INSTALL_DEB_FILE=setup/ubuntu18/libaudit-common_2.8.2-1ubuntu1.1_all.deb
UBUNTU_V18_LIBAUDIT_INSTALL_DEB_FILE=setup/ubuntu18/libaudit1_2.8.2-1ubuntu1.1_amd64.deb
UBUNTU_V18_LIBAUPARSE_INSTALL_DEB_FILE=setup/ubuntu18/libauparse0_2.8.2-1ubuntu1.1_amd64.deb
UBUNTU_V18_LIBC6_INSTALL_DEB_FILE=setup/ubuntu18/libc6_2.27-3ubuntu1.4_amd64.deb
UBUNTU_V18_LSB_BASE_INSTALL_DEB_FILE=setup/ubuntu18/lsb-base_9.20170808ubuntu1_all.deb

# upgrade ubuntu 20.04
UBUNTU_V20_LIBAUPARSE_INSTALL_DEB_FILE=setup/ubuntu20/libauparse0_2.8.5-2ubuntu6_amd64.deb
# upgrade ubuntu 21.04
UBUNTU_V21_LIBAUPARSE_INSTALL_DEB_FILE=setup/ubuntu21/libauparse0_3.0-2ubuntu1_amd64.deb
# upgrade ubuntu 22.04
UBUNTU_V22_LIBAUPARSE_INSTALL_DEB_FILE=setup/ubuntu22/libauparse0_3.0.7-1build1_amd64.deb
# upgrade ubuntu 23.04
UBUNTU_V2304_LIBAUPARSE_INSTALL_DEB_FILE=setup/ubuntu2304/libauparse0_3.0.9-1_amd64.deb
# upgrade ubuntu 23.10
UBUNTU_V2310_LIBAUPARSE_INSTALL_DEB_FILE=setup/ubuntu2310/libauparse0_3.1.1-1_amd64.deb

# install auditd in ubuntu 16.04
UBUNTU_V16_AUDITD_INSTALL_DEB_FILE=setup/ubuntu16/auditd_2.8.2-1ubuntu1.1_amd64.deb
# install auditd in ubuntu 18.04
UBUNTU_V18_AUDITD_INSTALL_DEB_FILE=setup/ubuntu18/auditd_2.8.2-1ubuntu1.1_amd64.deb
# install auditd in ubuntu 20.04
UBUNTU_V20_AUDITD_INSTALL_DEB_FILE=setup/ubuntu20/auditd_2.8.5-2ubuntu6_amd64.deb
# install auditd in ubuntu 21.04
UBUNTU_V21_AUDITD_INSTALL_DEB_FILE=setup/ubuntu21/auditd_3.0-2ubuntu1_amd64.deb
# install auditd in ubuntu 22.04
UBUNTU_V22_AUDITD_INSTALL_DEB_FILE=setup/ubuntu22/auditd_3.0.7-1build1_amd64.deb
# install auditd in ubuntu 23.04
UBUNTU_V2304_AUDITD_INSTALL_DEB_FILE=setup/ubuntu2304/auditd_3.0.9-1_amd64.deb
# install auditd in ubuntu 23.10
UBUNTU_V2310_AUDITD_INSTALL_DEB_FILE=setup/ubuntu2310/auditd_3.1.1-1_amd64.deb

# upgrade audit libs in oracle/rhel/centos 7.x
ORACLE_V7_AUDIT_LIBS_INSTALL_RPM_FILE=setup/oracle_rhel_centos7/audit-libs-2.8.5-4.el7.x86_64.rpm

# upgrade auditd in oracle/rhel/centos 7.x
ORACLE_V7_AUDITD_INSTALL_RPM_FILE=setup/oracle_rhel_centos7/audit-2.8.5-4.el7.x86_64.rpm

# auditd logs location
AUDITD_LOG_FILE=/var/log/audit/audit.log

# hash file
SHA1_AUDITD_RULES_CENTOS_BUILD_FILE=afa057a5b34c0d2042cf57711c87edfb64858e08
SHA1_AUDITD_RULES_CENTOS_V6_BUILD_FILE=1ae3d4b8c718fd7c884510aa7d4693da82da22c7

SHA1_RSYSLOG_AUDITD_CONF_BUILD_FILE=c32a3b334e77ea9c7b0fcd414934015b914468f6
SHA1_SELINUX_RSYSLOG_POLICY_BUILD_FILE=de42ba2d19f63a55ca28893c1a825cc45c1563b2

# messages
msg_error_not_support="Error: Cannot support OS type/version"
msg_error_auditd_not_found="Error: Auditd: not found"


## base funtions
# get hostname
vm_hostname=$(hostname)

# get current time install service
curr_time=$(date '+%Y.%m.%d_%H.%M.%S')

# print success message
function echo_success {
    # green color
    echo "$(tput setaf 2)$1 $(tput sgr0)"
}

# print error message
function echo_error {
	# red color
	echo "$(tput setaf 1)$1 $(tput sgr0)"
}


## custom fuctions
# determine version of operating system
function os_detection {
	vm_info=$(cat /etc/*-release)
	# OS_TYPE = ol/rhel/centos/sles
	OS_TYPE=$(echo $vm_info | grep -oP 'ID="\K[a-zA-Z]+(?=")' | head -1)
	
	if [ -z "$OS_TYPE" ]; then
		# OS_TYPE = ubuntu/fedora/debian/kali
		OS_TYPE=$(echo $vm_info | grep -oP 'ID=\K[a-zA-Z]+(?=\s)' | head -1 | tr '[:upper:]' '[:lower:]')
	fi

	if [[ "$OS_TYPE" == "ubuntu" ]]; then
		# OS_VER = 14/16/18/20/21/22/23 -> ubuntu
		if [ $(lsb_release -c | grep Codename | awk '{print $2}') == 'trusty' ] ;then 
			OS_VER=14
			OS_VER_SPEC=4
		elif [ $(lsb_release -c | grep Codename | awk '{print $2}') == 'xenial' ] ;then 
			OS_VER=16
			OS_VER_SPEC=4
		elif [ $(lsb_release -c | grep Codename | awk '{print $2}') == 'bionic' ] ;then 
			OS_VER=18
			OS_VER_SPEC=4
		elif [ $(lsb_release -c | grep Codename | awk '{print $2}') == 'focal' ] ;then 
			OS_VER=20
			OS_VER_SPEC=4
		elif [ $(lsb_release -c | grep Codename | awk '{print $2}') == 'hirsute' ] ;then 
			OS_VER=21
			OS_VER_SPEC=4
		elif [ $(lsb_release -c | grep Codename | awk '{print $2}') == 'jammy' ] ;then 
			OS_VER=22
			OS_VER_SPEC=4
		elif [ $(lsb_release -c | grep Codename | awk '{print $2}') == 'lunar' ] ;then 
			OS_VER=23
			OS_VER_SPEC=4
		elif [ $(lsb_release -c | grep Codename | awk '{print $2}') == 'mantic' ] ;then 
			OS_VER=23
			OS_VER_SPEC=10
		else
			echo "$msg_error_not_support"
			echo "Quit"
			exit 1
		fi
	elif [[ "$OS_TYPE" == "ol" ]] || [[ "$OS_TYPE" == "rhel" ]] || [[ "$OS_TYPE" == "centos" ]]; then
		# OS_VER = 4/5/6/7/8/9 -> oracle/centos/rhel
		OS_VER=$(echo $vm_info | grep -oP 'VERSION_ID="\K[0-9]+(?=.)' | head -1)
		OS_VER_SPEC=$(echo $vm_info | grep -oP 'VERSION_ID="\K[0-9.]+(?=")' | head -1 | grep -oP '\.\K[0-9]$')
		
		if [ -z "$OS_VER_SPEC" ]; then
			OS_VER_SPEC=0
		fi
		
		if [[ $OS_VER -lt 4 ]] || [[ $OS_VER -gt 9 ]] ; then
			echo_error "$msg_error_not_support"
			echo_error "Quit"
			exit 1
		fi
	elif [[ "$OS_TYPE" == "fedora" ]]; then
		# OS_VER = 20/21/22/.../41
		OS_VER=$(echo $vm_info | grep -oP 'VERSION_ID=\K[0-9]+' | head -1)
		OS_VER_SPEC=0
	elif [[ "$OS_TYPE" == "sles" ]]; then
		# OS_VER = 12/13/14/15
		OS_VER=$(echo $vm_info | grep -oP 'VERSION_ID="\K[0-9]+(?=.)' | head -1)
		OS_VER_SPEC=$(echo $vm_info | grep -oP 'VERSION_ID="\K[0-9.]+(?=")' | head -1 | grep -oP '\.\K[0-9]$')
		
		if [ -z "$OS_VER_SPEC" ]; then
			OS_VER_SPEC=0
		fi
	elif [[ "$OS_TYPE" == "debian" ]] || [[ "$OS_TYPE" == "kali" ]]; then
		echo_error "$msg_error_not_support"
		echo_error "Quit"
		exit 1
	else
		# RHEL 6.x
		if grep -q "Red Hat" <<< "$vm_info"; then
			OS_TYPE="rhel"
			OS_VER=$(echo $vm_info | grep -oP 'release\s\K[0-9]+(?=\.)' | head -1)
			OS_VER_SPEC=$(echo $vm_info | grep -oP 'release\s\K[0-9.\s]+(?=\()' | head -1 | grep -oP '\.\K[0-9]+')
		else
			echo_error "$msg_error_not_support"
			echo_error
			"Quit"
			exit 1
		fi
	fi
}


# get information of linux server
function system_info {
	echo_success "##1. System information ##"
	echo_success "- Start Time: $curr_time"
	echo_success "- OS Type: $OS_TYPE"
	echo_success "- OS Version: $OS_VER.$OS_VER_SPEC"
	echo_success "- Hostname: $vm_hostname"
	echo_success "- IP Address: "
	str=$(ip address)
	# Exclude: 127.x.x.x, 169.x.x.x, 255.x.x.x, 0.x.x.x
	echo $str | grep -oP '\b(?!127|169|255|0\.\d{1,3}\.\d{1,3}\.\d{1,3}\b)\d{1,3}\.\d{1,3}\.\d{1,3}\.\d{1,3}\b(?=\/)'
	echo -e "Done\n"
}


## install auditd
# install auditd in ubuntu 16.04
function auditd_install_ubuntu_v16 {
	# upgrade package
	echo_success "##### Start upgrade package in ubuntu system #####"
	echo_success "Start upgrade libaudit_common package"
	dpkg -i $UBUNTU_V16_LIBAUDIT_COMMON_INSTALL_DEB_FILE
	echo ""

	echo_success "Start upgrade libaudit package"
	dpkg -i $UBUNTU_V16_LIBAUDIT_INSTALL_DEB_FILE
	echo ""

	echo_success "Start upgrade libauparse package"
	dpkg -i $UBUNTU_V16_LIBAUPARSE_INSTALL_DEB_FILE
	echo ""

	echo_success "Start upgrade lsb_base package"
	dpkg -i $UBUNTU_V16_LSB_BASE_INSTALL_DEB_FILE
	echo -e "\nDone upgrade package in ubuntu system\n"

	# install auditd package
	echo_success "Install auditd service"
	dpkg -i $UBUNTU_V16_AUDITD_INSTALL_DEB_FILE
	return_value=$?

	if [ $return_value != 0 ]; then
		echo_error "Error: Insstall auditd service."
		echo_error "Quit"
		exit 1
	fi
}


# install auditd in ubuntu 18.04
function auditd_install_ubuntu_v18 {
	# upgrade package
	echo_success "##### Start upgrade package in ubuntu system #####"
	echo_success "Start upgrade libaudit_common package"
	dpkg -i $UBUNTU_V18_LIBAUDIT_COMMON_INSTALL_DEB_FILE
	echo ""

	echo_success "Start upgrade libaudit package"
	dpkg -i $UBUNTU_V18_LIBAUDIT_INSTALL_DEB_FILE
	echo ""

	echo_success "Start upgrade libauparse package"
	dpkg -i $UBUNTU_V18_LIBAUPARSE_INSTALL_DEB_FILE
	echo ""

	echo_success "Start upgrade libc6 package"
	dpkg -i $UBUNTU_V18_LIBC6_INSTALL_DEB_FILE
	echo ""

	echo_success "Start upgrade lsb_base package"
	dpkg -i $UBUNTU_V18_LSB_BASE_INSTALL_DEB_FILE
	echo -e "\nDone upgrade package in ubuntu system\n"

	# install auditd package
	echo_success "Install auditd service"
	dpkg -i $UBUNTU_V18_AUDITD_INSTALL_DEB_FILE
	return_value=$?

	if [ $return_value != 0 ]; then
		echo_error "Error: Insstall auditd service."
		echo_error "Quit"
		exit 1
	fi
}


# install auditd in ubuntu 20.04
function auditd_install_ubuntu_v20 {
	# upgrade package
	echo_success "##### Start upgrade package in ubuntu system #####"
	echo_success "Start upgrade libaudit_common package"
	dpkg -i $UBUNTU_V20_LIBAUPARSE_INSTALL_DEB_FILE
	return_value=$?
	if [ $return_value != 0 ]; then
		echo_error "Error: Fail to upgrade libauparse packages"
		echo_error "Quit"
		exit 1
	fi
	echo ""

	echo_success "Start install auditd service"
	dpkg -i $UBUNTU_V20_AUDITD_INSTALL_DEB_FILE
	return_value=$?
	if [ $return_value != 0 ]; then
		echo_error "Error: Fail to install auditd service"
		echo_error "Quit"
		exit 1
	fi
}


# install auditd in ubuntu 21.04
function auditd_install_ubuntu_v21 {
	# upgrade package
	echo_success "##### Start upgrade package in ubuntu system #####"
	echo_success "Start upgrade libaudit_common package"
	dpkg -i $UBUNTU_V21_LIBAUPARSE_INSTALL_DEB_FILE
	return_value=$?
	if [ $return_value != 0 ]; then
		echo_error "Error: Fail to upgrade libauparse packages"
		echo_error "Quit"
		exit 1
	fi
	echo ""

	echo_success "Start install auditd service"
	dpkg -i $UBUNTU_V21_AUDITD_INSTALL_DEB_FILE
	return_value=$?
	if [ $return_value != 0 ]; then
		echo_error "Error: Fail to install auditd service"
		echo_error "Quit"
		exit 1
	fi
}


# install auditd in ubuntu 22.04
function auditd_install_ubuntu_v22 {
	# upgrade package
	echo_success "##### Start upgrade package in ubuntu system #####"
	echo_success "Start upgrade libaudit_common package"
	dpkg -i $UBUNTU_V22_LIBAUPARSE_INSTALL_DEB_FILE
	return_value=$?
	if [ $return_value != 0 ]; then
		echo_error "Error: Fail to upgrade libauparse packages"
		echo_error "Quit"
		exit 1
	fi
	echo ""

	echo_success "Start install auditd service"
	dpkg -i $UBUNTU_V22_AUDITD_INSTALL_DEB_FILE
	return_value=$?
	if [ $return_value != 0 ]; then
		echo_error "Error: Fail to install auditd service"
		echo_error "Quit"
		exit 1
	fi
}


# install auditd in ubuntu 23.04
function auditd_install_ubuntu_v2304 {
	# upgrade package
	echo_success "##### Start upgrade package in ubuntu system #####"
	echo_success "Start upgrade libaudit_common package"
	dpkg -i $UBUNTU_V2304_LIBAUPARSE_INSTALL_DEB_FILE
	return_value=$?
	if [ $return_value != 0 ]; then
		echo_error "Error: Fail to upgrade libauparse packages"
		echo_error "Quit"
		exit 1
	fi
	echo ""

	echo_success "Start install auditd service"
	dpkg -i $UBUNTU_V2304_AUDITD_INSTALL_DEB_FILE
	return_value=$?
	if [ $return_value != 0 ]; then
		echo_error "Error: Fail to install auditd service"
		echo_error "Quit"
		exit 1
	fi
}


# install auditd in ubuntu 23.10
function auditd_install_ubuntu_v2310 {
	# upgrade package
	echo_success "##### Start upgrade package in ubuntu system #####"
	echo_success "Start upgrade libaudit_common package"
	dpkg -i $UBUNTU_V2310_LIBAUPARSE_INSTALL_DEB_FILE
	return_value=$?
	if [ $return_value != 0 ]; then
		echo_error "Error: Fail to upgrade libauparse packages"
		echo_error "Quit"
		exit 1
	fi
	echo ""

	echo_success "Start install auditd service"
	dpkg -i $UBUNTU_V2310_AUDITD_INSTALL_DEB_FILE
	return_value=$?
	if [ $return_value != 0 ]; then
		echo_error "Error: Fail to install auditd service"
		echo_error "Quit"
		exit 1
	fi
}

# upgrade auditd in oracle/rhel/centos 7.x
function auditd_upgrade_ol_rhel_centos_v7 {
	# upgrade package
	echo_success "##### Start upgrade package in oracle/rhel/centos system #####"

	echo_success "Remove old auditd package"
	yum remove audit -y
	echo ""

	echo_success "Start upgrade audit-libs package"
	rpm -Uvh $ORACLE_V7_AUDIT_LIBS_INSTALL_RPM_FILE
	echo ""

	echo_success "Start upgrade auditd package"
	rpm -Uvh $ORACLE_V7_AUDITD_INSTALL_RPM_FILE
	echo ""
}

# install auditd in oracle/rhel/centos 7.x
function auditd_install_ol_rhel_centos_v7 {
	# upgrade package
	echo_success "##### Start install auditd in oracle/rhel/centos system #####"

	echo_success "Start install audit-libs package"
	rpm -ivh $ORACLE_V7_AUDIT_LIBS_INSTALL_RPM_FILE
	echo ""

	echo_success "Start install auditd package"
	rpm -ivh $ORACLE_V7_AUDITD_INSTALL_RPM_FILE
	echo ""
}

# install auditd
function auditd_install {
	echo_success "##2. Start install/upgrade auditd service ##"
	if [[ "$OS_TYPE" == "ubuntu" ]]; then
		if [ $OS_VER = 16 ]; then
			auditd_install_ubuntu_v16
		elif [ $OS_VER = 18 ]; then
			auditd_install_ubuntu_v18
		elif [ $OS_VER = 20 ]; then
			auditd_install_ubuntu_v20
		elif [ $OS_VER = 21 ]; then
			auditd_install_ubuntu_v21
		elif [ $OS_VER = 22 ]; then
			auditd_install_ubuntu_v22
		elif [ $OS_VER = 23 ]; then
			if [ $OS_VER_SPEC = 4 ]; then
				auditd_install_ubuntu_v2304
			elif [ $OS_VER_SPEC = 10 ]; then
				auditd_install_ubuntu_v2310
			fi
		else
			echo_error "$msg_error_not_support"
			echo_error "Quit"
			exit 1
		fi
	elif [[ "$OS_TYPE" == "rhel" ]] || [[ "$OS_TYPE" == "ol" ]] || [[ "$OS_TYPE" == "centos" ]] || [[ "$OS_TYPE" == "fedora" ]] || [[ "$OS_TYPE" == "sles" ]]; then
		# Ex: audit-2.8.5-4.el7.x86_64
		str=$(rpm -qa audit)
		AUDITD_VER=${str:6:1}
		AUDITD_VER_SPEC=${str:8:1}
		
		if [ -z "$AUDITD_VER" ] || [ -z "$AUDITD_VER_SPEC" ]; then
			echo_error "$msg_error_auditd_not_found"
			if [[ "$OS_TYPE" == "rhel" ]] || [[ "$OS_TYPE" == "ol" ]] || [[ "$OS_TYPE" == "centos" ]]; then
				if [[ $OS_VER -lt 7 ]] || [[ $OS_VER -gt 7 ]]; then
					echo_error "Error: Please install auditd manually"
					echo_error "Quit"
					exit 1
				else	# RHEL/Oracle/CentOS 7.x
					auditd_install_ol_rhel_centos_v7
				fi
			elif [[ "$OS_TYPE" == "fedora" ]]; then
				echo_error "Error: Please install auditd manually in Fedora system"
				echo_error "Quit"
			elif [[ "$OS_TYPE" == "sles" ]]; then
				echo_error "Error: Please install auditd manually in SUSE system"
				echo_error "Quit"
			fi
		else
			echo "auditd: Installed in RHEL/Oracle/CentOS/Fedora/SUSE"
			echo ""
		fi
		
		# Upgrade auditd in RHEL/Oracle/CentOS 7.x to 2.8.5 version
		if [[ "$OS_TYPE" == "rhel" ]] || [[ "$OS_TYPE" == "ol" ]] || [[ "$OS_TYPE" == "centos" ]]; then
			if [ $OS_VER = 7 ]; then
				if [ $AUDITD_VER_SPEC -lt 8 ]; then
					echo "auditd: Upgrade version from $AUDITD_VER.$AUDITD_VER_SPEC to 2.8.5"
					echo ""
					auditd_upgrade_ol_rhel_centos_v7
				fi
			fi
		fi
	else
		echo_error "$msg_error_not_support"
		echo_error "Quit"
		exit 1
	fi
}

## config auditd
# config auditd service
function auditd_config {
    echo_success "##3. Start config auditd service ##"
    echo_success "# Check information auditd service #"

	if [[ "$OS_TYPE" == "rhel" ]] || [[ "$OS_TYPE" == "ol" ]] || [[ "$OS_TYPE" == "centos" ]] || [[ "$OS_TYPE" == "fedora" ]] || [[ "$OS_TYPE" == "sles" ]]; then
		echo_success "RPM version: "
		rpm --version
		echo_success "Auditd version: "
		rpm -qa audit
	elif [[ "$OS_TYPE" == "ubuntu" ]]; then 
		echo_success "dpkg version: "
		dpkg --version
		echo_success "Auditd version: "
		dpkg -l | grep auditd
	else
		echo_error "$msg_error_not_support"
		echo_error "Quit"
		exit 1
	fi
	echo ""

    echo_success "# Config auditd service #"
    auditd_rules_file=/etc/audit/rules.d/audit.rules
    auditd_rules_bak_file=/etc/audit/rules.d/$curr_time"_audit.rules.bak"

	auditd_rules_spec_file=/etc/audit/audit.rules
	auditd_rules_spec_bak_file=/etc/audit/$curr_time"_audit.rules.bak"

    # backup current rule file, create a new rule file
	echo_success "Auditd rules: Backup current rule file"
    if [ -f $auditd_rules_file ]; then
        cp $auditd_rules_file $auditd_rules_bak_file
	else
		cp $auditd_rules_spec_file $auditd_rules_spec_bak_file
    fi

    echo_success "Auditd rules: Create new rule file"
	if [[ "$OS_TYPE" == "rhel" ]] || [[ "$OS_TYPE" == "ol" ]] || [[ "$OS_TYPE" == "centos" ]]; then
		# Copy audit.rules to /etc/audit/rules.d/audit.rules
		if [ -f $auditd_rules_file ]; then
			if [ $OS_VER = 6 ]; then
				if [[ "$OS_TYPE" == "rhel" ]]; then
					cp $AUDITD_RULES_RHEL_V6_BUILD_FILE $auditd_rules_file
				else
					cp $AUDITD_RULES_CENTOS_V6_BUILD_FILE $auditd_rules_file
				fi
			elif [ $OS_VER = 5 ]; then
				cp $AUDITD_RULES_CENTOS_V4_BUILD_FILE $auditd_rules_file
			elif [ $OS_VER = 4 ]; then
				cp $AUDITD_RULES_CENTOS_V4_BUILD_FILE $auditd_rules_file
			else
				cp $AUDITD_RULES_CENTOS_BUILD_FILE $auditd_rules_file
			fi
		else
		# Copy audit.rules to /etc/audit/audit.rules
			if [ $OS_VER = 6 ]; then
				if [[ "$OS_TYPE" == "rhel" ]]; then
					cp $AUDITD_RULES_RHEL_V6_BUILD_FILE $auditd_rules_spec_file
				else
					cp $AUDITD_RULES_CENTOS_V6_BUILD_FILE $auditd_rules_spec_file
				fi
			elif [ $OS_VER = 4 ]; then
				cp $AUDITD_RULES_CENTOS_V4_BUILD_FILE $auditd_rules_spec_file
			else
				cp $AUDITD_RULES_CENTOS_BUILD_FILE $auditd_rules_spec_file
			fi
		fi

		if [ $OS_VER = 6 ]; then
			if [[ "$OS_TYPE" == "ol" ]] || [[ "$OS_TYPE" == "centos" ]]; then
				echo_success "Load rules to kernel"
				augenrules --load
			elif [[ "$OS_TYPE" == "rhel" ]]; then
				if [[ $OS_VER_SPEC -ge 7 ]]; then
					echo_success "Load rules to kernel"
					augenrules --load
				fi
			fi
		elif [[ $OS_VER -gt 6 ]]; then
			echo_success "Load rules to kernel"
			augenrules --load
		fi
	elif [[ "$OS_TYPE" == "ubuntu" ]]; then
		if [ $OS_VER = 16 ]; then
			cp $AUDITD_RULES_UBUNTU_V16_BUILD_FILE $auditd_rules_file
		elif [ $OS_VER = 18 ]; then
			cp $AUDITD_RULES_UBUNTU_V18_BUILD_FILE $auditd_rules_file
		else
			cp $AUDITD_RULES_UBUNTU_BUILD_FILE $auditd_rules_file
		fi

		echo_success "Load rules to kernel"
		augenrules --load
	elif [[ "$OS_TYPE" == "fedora" ]]; then
		if [ $OS_VER = 20 ]; then
			cp $AUDITD_RULES_FEDORA_V20_BUILD_FILE $auditd_rules_file
		else
			cp $AUDITD_RULES_CENTOS_BUILD_FILE $auditd_rules_file
		fi

		echo_success "Load rules to kernel"
		augenrules --load
	elif [[ "$OS_TYPE" == "sles" ]]; then
		if [[ $OS_VER -le 12 ]]; then
			if [[ $OS_VER_SPEC -le 4 ]]; then
				cp $AUDITD_RULES_SUSE_V12_BUILD_FILE $auditd_rules_file
			else
				cp $AUDITD_RULES_SUSE_V12SP5_BUILD_FILE $auditd_rules_file
			fi
		else
			cp $AUDITD_RULES_CENTOS_BUILD_FILE $auditd_rules_file
		fi

		echo_success "Load rules to kernel"
		augenrules --load
	else
		echo_error "$msg_error_not_support"
		echo_error "Quit"
		exit 1
	fi
	echo ""

    auditd_conf_file=/etc/audit/auditd.conf
    auditd_conf_bak_file=/etc/audit/$curr_time"_auditd.conf.bak"

    # backup current config file, modify a config file
    if [ -f $auditd_conf_file ]; then
        echo_success "Auditd config: Backup current config file"
        cp $auditd_conf_file $auditd_conf_bak_file
    fi 

    echo_success "Auditd config: Modify current config file"
	if [[ "$OS_TYPE" == "rhel" ]] || [[ "$OS_TYPE" == "ol" ]] || [[ "$OS_TYPE" == "centos" ]]; then
    	# Linux 7.x or higher, Change log_format: RAW -> ENRICHED 
    	if [[ $OS_VER -ge 7 ]]; then
        	echo "Auditd config: Change log_format: RAW -> ENRICHED"
        	sudo sed -i "s/log_format \= RAW/log_format \= $AUDITD_LOG_FORMAT/" $auditd_conf_file
    	fi
	elif [[ "$OS_TYPE" == "fedora" ]]; then
		# Fedora 20 -> 26
		if [ $OS_VER -le 26 ]; then
			echo "Auditd config: Not change log_format: RAW -> ENRICHED"
		else
			echo "Auditd config: Change log_format: RAW -> ENRICHED"
        	sudo sed -i "s/log_format \= RAW/log_format \= $AUDITD_LOG_FORMAT/" $auditd_conf_file
		fi
	elif [[ "$OS_TYPE" == "sles" ]]; then
		# SUSE 11, 12 -> SP4
		if [[ $OS_VER -le 12 ]]; then
			if [[ $OS_VER_SPEC -le 4 ]]; then
				echo "Auditd config: Not change log_format: RAW -> ENRICHED"
			else
				echo "Auditd config: Change log_format: RAW -> ENRICHED"
				sudo sed -i "s/log_format \= RAW/log_format \= $AUDITD_LOG_FORMAT/" $auditd_conf_file
			fi
		else	# SUSE 12SP5, 15 -> SP5
			echo "Auditd config: Change log_format: RAW -> ENRICHED"
        	sudo sed -i "s/log_format \= RAW/log_format \= $AUDITD_LOG_FORMAT/" $auditd_conf_file
		fi
	elif [[ "$OS_TYPE" == "ubuntu" ]]; then
		echo "Auditd config: Change log_format: RAW -> ENRICHED"
    	sudo sed -i "s/log_format \= RAW/log_format \= $AUDITD_LOG_FORMAT/" $auditd_conf_file
	else
		echo_error "$msg_error_not_support"
	fi

	# set max_log_file: 8MB -> 256MB
	str="max_log_file\/\=\/$AUDITD_MAX_SIZE_LOG_FILE"
	if grep -q $str "$auditd_conf_file"; then
		echo "Auditd config: max_log_file = $AUDITD_MAX_SIZE_LOG_FILE"
	else
		find_str=$(cat $auditd_conf_file| grep "max_log_file ")
		# echo_error "Auditd config: Origin: $find_str"
		escape_str=$(printf "%q" "$find_str")
		echo "Auditd config: Set max_log_file = $AUDITD_MAX_SIZE_LOG_FILE"
		sudo sed -i "s/$escape_str/max_log_file \= $AUDITD_MAX_SIZE_LOG_FILE/" $auditd_conf_file
	fi

	# set num_logs: 5 file
	str="num_logs\/\=\/$AUDITD_MAX_NUM_LOG_FILE"
	if grep -q $str "$auditd_conf_file"; then
		echo "Auditd config: num_logs = $AUDITD_MAX_NUM_LOG_FILE"
	else
		find_str=$(cat $auditd_conf_file| grep num_logs)
		# echo_error "Auditd config: Origin: $find_str"
		escape_str=$(printf "%q" "$find_str")
		echo "Auditd config: Set num_logs = $AUDITD_MAX_NUM_LOG_FILE"
		sudo sed -i "s/$escape_str/num_logs \= $AUDITD_MAX_NUM_LOG_FILE/" $auditd_conf_file
	fi

	# set max_log_file_action = ROTATE
	str="max_log_file_action\/\=\/$AUDITD_MAX_LOG_FILE_ACTION"
	if grep -q $str "$auditd_conf_file"; then
		echo "Auditd config: max_log_file_action = $AUDITD_MAX_LOG_FILE_ACTION"
	else
		find_str=$(cat $auditd_conf_file| grep max_log_file_action)
		# echo_error "Auditd config: Origin: $find_str"
		escape_str=$(printf "%q" "$find_str")
		echo "Auditd config: Set max_log_file_action = $AUDITD_MAX_LOG_FILE_ACTION"
		sudo sed -i "s/$escape_str/max_log_file_action \= $AUDITD_MAX_LOG_FILE_ACTION/" $auditd_conf_file
	fi

	# set disk_full_action = SUSPEND
	str="disk_full_action\/\=\/$AUDITD_DISK_FULL_ACTION"
	if grep -q $str "$auditd_conf_file"; then
		echo "Auditd config: disk_full_action = SUSPEND"
	else
		find_str=$(cat $auditd_conf_file| grep disk_full_action)
		# echo_error "Auditd config: Origin: $find_str"
		escape_str=$(printf "%q" "$find_str")
		echo "Auditd config: Set disk_full_action = $AUDITD_DISK_FULL_ACTION"
		sudo sed -i "s/$escape_str/disk_full_action \= $AUDITD_DISK_FULL_ACTION/" $auditd_conf_file
	fi
	
	if [[ "$OS_TYPE" == "fedora" ]]; then
		# Fedora 20 
		if [ $OS_VER = 20 ]; then
			audispd_conf_file=/etc/audisp/audispd.conf
			audispd_conf_bak_file=/etc/audisp/$curr_time"_audispd.conf.bak"
			
			# backup current config file, modify a config file
			if [ -f $audispd_conf_file ]; then
				echo_success "Audispd config: Backup current config file"
				cp $audispd_conf_file $audispd_conf_bak_file
			fi 
			# set q_depth = 1200
			str="q_depth\/\=\/$AUDITD_QDEPTH"
			if grep -q $str "$audispd_conf_file"; then
				echo "Audispd config: q_depth = $AUDITD_QDEPTH"
			else
				find_str=$(cat $audispd_conf_file| grep q_depth)
				escape_str=$(printf "%q" "$find_str")
				echo "Audispd config: Set q_depth = $AUDITD_QDEPTH (from 150)"
				sudo sed -i "s/$escape_str/q_depth \= $AUDITD_QDEPTH/" $audispd_conf_file
			fi
		fi
	fi
	
	echo ""

    # check status auditd service
    echo_success "Restart auditd service"
    service auditd restart
	echo ""

    echo_success "Enable auditd service startup with system"
	if [[ "$OS_TYPE" == "rhel" ]] || [[ "$OS_TYPE" == "ol" ]] || [[ "$OS_TYPE" == "centos" ]]; then
		if [[ $OS_VER -ge 7 ]]; then
			systemctl enable auditd
		else
			chkconfig auditd on
		fi
	elif [[ "$OS_TYPE" == "ubuntu" ]] || [[ "$OS_TYPE" == "fedora" ]] || [[ "$OS_TYPE" == "sles" ]]; then
		systemctl enable auditd
	else
		echo "$msg_error_not_support"
	fi

    str=$(service auditd status)
    return_value=$?
    if [ $return_value != 0 ]; then
        if [ $return_value != 3 ]; then
            echo_error "Error: Not found auditd service"
            echo_error "Quit"
            exit 1
        fi
    fi

	echo ""
    if ! grep -q "running" <<< "$str"; then
        echo_success "Auditd status: stop (dead)"
    else
        echo_success "Auditd status: active (running)"
    fi
    echo -e "Done\n"
}


## config rsyslog
# config selinux policy
function selinux_config {
    echo_success "## Start config selinux policy ##"

    echo_success "selinux state: "
    sestatus
    echo ""

    str=$(sestatus | grep "SELinux status" | awk '{print $3}')
    if [[ $str = "disabled" ]]; then
        echo "SELinux is disabled"
    else
		echo_success "# Import config selinux policy for rsyslog service #"
		if [[ "$OS_TYPE" == "rhel" ]] || [[ "$OS_TYPE" == "ol" ]] || [[ "$OS_TYPE" == "centos" ]]; then
			echo "$OS_TYPE $OS_VER.$OS_VER_SPEC: Import selinux policy for $SYSLOG_TYPE"
			# RHEL/Oracle/CentOS <= 6.x
			if [[ $OS_VER -le 6 ]]; then
				semodule -i $SELINUX_RSYSLOG_POLICY_CONF_V6_BUILD_FILE
			elif [ $OS_VER = 7 ]; then
				if [[ "$OS_TYPE" == "ol" ]]; then
					semodule -i $SELINUX_RSYSLOG_POLICY_CONF_V6_BUILD_FILE
				else
					semodule -i $SELINUX_RSYSLOG_POLICY_CONF_BUILD_FILE
				fi
			else
				semodule -i $SELINUX_RSYSLOG_POLICY_CONF_BUILD_FILE
			fi

			semodule -d rsyslog
			semodule -e rsyslog
		elif [[ "$OS_TYPE" == "fedora" ]]; then
			# Fedora <= 20
			if [[ $OS_VER -le 26 ]]; then
				semodule -i $SELINUX_RSYSLOG_POLICY_CONF_V6_BUILD_FILE
			else
				semodule -i $SELINUX_RSYSLOG_POLICY_CONF_BUILD_FILE
			fi

			semodule -d rsyslog
			semodule -e rsyslog
		elif [[ "$OS_TYPE" == "sles" ]]; then
			# SUSE 11, 12, 15
			echo "SELinux: Not import selinux policy"
		fi

		echo ""
        echo_success "Verify SELinux Config"
        ps -efZ | grep rsyslog
    fi

    echo -e "Done\n"
}


# config rsyslog service
function rsyslog_config {
    echo_success "##4. Start config syslog/rsyslog/syslog-ng service ##"

	syslog_conf_file=""
	syslog_conf_bak_file=""

    echo_success "# Check information syslog service #"
	if [[ "$OS_TYPE" == "rhel" ]] || [[ "$OS_TYPE" == "ol" ]] || [[ "$OS_TYPE" == "centos" ]]; then
    	# Linux 4.x or older
    	if [[ $OS_VER -le 4 ]]; then
			syslog_conf_file=/etc/syslog.conf
			syslog_conf_bak_file=/etc/$curr_time"_syslog.conf.bak"
			SYSLOG_TYPE=sysklogd
			echo_success "$SYSLOG_TYPE version: "
			rpm -qa | grep sysklogd
		else
			str=$(rpm -qa | grep syslog-ng)
			len_str=${#str}
			if [ $len_str != 0 ]; then
				SYSLOG_TYPE=syslog-ng
				syslog_conf_file=/etc/syslog-ng/syslog-ng.conf
				syslog_conf_bak_file=/etc/syslog-ng/$curr_time"_syslog-ng.conf.bak"
				echo_success "$SYSLOG_TYPE version: "
				rpm -qa | grep syslog-ng
			else
				SYSLOG_TYPE=rsyslog
				syslog_conf_file=/etc/rsyslog.conf
				syslog_conf_bak_file=/etc/$curr_time"_rsyslog.conf.bak"
				rpm -qa | grep rsyslog
			fi
    	fi
	elif [[ "$OS_TYPE" == "ubuntu" ]]; then
		syslog_conf_file=/etc/rsyslog.conf
		syslog_conf_bak_file=/etc/$curr_time"_rsyslog.conf.bak"
		SYSLOG_TYPE=rsyslog
		echo_success "$SYSLOG_TYPE version: "
		dpkg -l | grep rsyslog
	elif [[ "$OS_TYPE" == "fedora" ]] || [[ "$OS_TYPE" == "sles" ]]; then
		SYSLOG_TYPE=rsyslog
		syslog_conf_file=/etc/rsyslog.conf
		syslog_conf_bak_file=/etc/$curr_time"_rsyslog.conf.bak"
		rpm -qa | grep rsyslog
	else
		echo_error "$msg_error_not_support"
		echo_error "Quit"
        exit 1
	fi
	echo ""

	# backup current config file, modify a config file
	if [ -f $syslog_conf_file ]; then
		echo_success "syslog/rsyslog/syslog-ng config: Backup current config file"
		cp $syslog_conf_file $syslog_conf_bak_file
	fi

	echo_success "syslog/rsyslog/syslog-ng config: Modify current config file"
	if [[ $SYSLOG_TYPE == "sysklogd" ]]; then	# Use sysklogd
		str="\$ModLoad imfile"
        if ! grep -q $str "$syslog_conf_file"; then
            echo_success "Config $SYSLOG_TYPE for audit logs"
            echo $str >> $syslog_conf_file
            echo "\$InputFileName /var/log/audit/audit.log" >> $syslog_conf_file
            echo "\$InputFileTag audit_log" >> $syslog_conf_file
            echo "\$InputFileSeverity info" >> $syslog_conf_file
            echo "\$InputFileFacility local6" >> $syslog_conf_file
            echo "\$InputRunFileMonitor" >> $syslog_conf_file
            echo "\$InputFilePollInterval 5" >> $syslog_conf_file
        fi

		# config selinux policy for syslog service
        selinux_config

		# UDP/514 -> *.* @siem_ip:514 or TCP/514 -> *.* @@siem_ip:514
        str="@$siem_ip:514"
        if ! grep -q $str "$syslog_conf_file"; then
            echo_success "$siem_solution Log Collector: $siem_ip"
            echo "*.* "$str >> $syslog_conf_file
        fi

		echo_success "Restart $SYSLOG_TYPE service"
		sleep 2
        service syslog restart

		echo ""
		str=$(service syslog status)
		if ! grep -q "running" <<< "$str"; then
			echo_success "syslog status: stop (dead)"
		else
			echo_success "syslog status: active (running)"
        fi
	elif [[ $SYSLOG_TYPE == "syslog-ng" ]]; then	# Use syslog-ng
		str="udp(\"$siem_ip\""
		if ! grep -q $str "$syslog_conf_file"; then
			echo_success "$siem_solution Log Collector: $siem_ip"
			echo "destination udp_syslog{udp(\"$siem_ip\" port(514));};" >> $syslog_conf_file
			echo "log{source(s_sys); destination(udp_syslog);};" >> $syslog_conf_file
		fi

		syslog_auditd_conf_file=/etc/syslog-ng/conf.d/syslogng_auditd.conf
        syslog_auditd_conf_bak_file=/etc/syslog-ng/conf.d/$curr_time"_syslogng_auditd.conf.bak"

        # backup current config file, create a new config file
        if [ -f $syslog_auditd_conf_file ]; then
            echo_success "$SYSLOG_TYPE config for auditd: Backup current config file"
            cp $syslog_auditd_conf_file $syslog_auditd_conf_bak_file
        fi

		echo_success "syslog-ng config for auditd: Create new config file"
		cp $SYSLOGNG_AUDITD_CONF_BUILD_FILE $syslog_auditd_conf_file
		echo ""

		echo_success "Restart $SYSLOG_TYPE service"
		sleep 2
        service syslog-ng restart

		echo ""
		str=$(service syslog-ng status)
		if ! grep -q "running" <<< "$str"; then
			echo_success "$SYSLOG_TYPE status: stop (dead)"
		else
			echo_success "$SYSLOG_TYPE status: active (running)"
        fi
	else # Use rsyslog
		if [[ "$OS_TYPE" == "rhel" ]] || [[ "$OS_TYPE" == "ol" ]] || [[ "$OS_TYPE" == "centos" ]]; then
			str="\*\.info;mail.none;authpriv.none;cron.none;local6.none"
			if ! grep -q $str "$syslog_conf_file"; then
				echo "Change: *.info;mail.none;authpriv.none;cron.none;local6.none	/var/log/messages"
				sudo sed -i "s/\*.info;mail.none;authpriv.none;cron.none/$str/" $syslog_conf_file
			fi
			echo ""

			# config selinux policy for syslog service
			selinux_config
		fi

		# UDP/514 -> *.* @siem_ip:514 or TCP/514 -> *.* @@siem_ip:514
        str="@$siem_ip:514"
        if ! grep -q $str "$syslog_conf_file"; then
            echo_success "$siem_solution Log Collector: $siem_ip"
            echo "*.* "$str >> $syslog_conf_file
        fi

		syslog_auditd_conf_file=/etc/rsyslog.d/rsyslog_auditd.conf
        syslog_auditd_conf_bak_file=/etc/rsyslog.d/$curr_time"_rsyslog_auditd.conf.bak"

        # backup current config file, create a new config file
        if [ -f $syslog_auditd_conf_file ]; then
            echo_success "rsyslog config for auditd: Backup current config file"
            cp $syslog_auditd_conf_file $syslog_auditd_conf_bak_file
        fi

		# Copy rsyslog_auditd for rsyslog service
		if [[ "$OS_TYPE" == "rhel" ]] || [[ "$OS_TYPE" == "ol" ]] || [[ "$OS_TYPE" == "centos" ]]; then
			if [[ $OS_VER -le 6 ]]; then
				echo_success "$SYSLOG_TYPE config for auditd: Create new config file"
				cp $RSYSLOG_AUDITD_CONF_V6_BUILD_FILE $syslog_auditd_conf_file
			else
				echo_success "$SYSLOG_TYPE config for auditd: Create new config file"
				cp $RSYSLOG_AUDITD_CONF_BUILD_FILE $syslog_auditd_conf_file
			fi
		elif [[ "$OS_TYPE" == "fedora" ]]; then
			if [[ $OS_VER = 20 ]]; then
				echo_success "$SYSLOG_TYPE config for auditd: Create new config file"
				cp $RSYSLOG_AUDITD_CONF_V6_BUILD_FILE $syslog_auditd_conf_file
			else
				echo_success "$SYSLOG_TYPE config for auditd: Create new config file"
				cp $RSYSLOG_AUDITD_CONF_BUILD_FILE $syslog_auditd_conf_file
			fi
		elif [[ "$OS_TYPE" == "sles" ]]; then
			if [[ $OS_VER = 12 ]]; then
				echo_success "$SYSLOG_TYPE config for auditd: Create new config file"
				cp $RSYSLOG_AUDITD_CONF_V6_BUILD_FILE $syslog_auditd_conf_file
			else
				echo_success "$SYSLOG_TYPE config for auditd: Create new config file"
				cp $RSYSLOG_AUDITD_CONF_BUILD_FILE $syslog_auditd_conf_file
			fi
		else
			echo_success "$SYSLOG_TYPE config for auditd: Create new config file"
			cp $RSYSLOG_AUDITD_CONF_BUILD_FILE $syslog_auditd_conf_file
    	fi
		echo ""

		echo_success "Restart $SYSLOG_TYPE service"
		sleep 2
        service rsyslog restart

		str=$(service rsyslog status)
		echo ""
		if ! grep -q "running" <<< "$str"; then
			echo_success "$SYSLOG_TYPE status: stop (dead)"
		else
			echo_success "$SYSLOG_TYPE status: active (running)"
        fi
	fi
	echo ""

    echo_success "syslog/rsyslog/syslog-ng connection: "
	netstat -ano | grep "514"

    echo -e "Done\n"
}


# check auditd logs
function auditd_log {
	echo_success "##4. Start check auditd log ##"
	sleep 3
	tail -n 50 $AUDITD_LOG_FILE
}

##### Execute functions #####
echo_success "##### Start config auditd service and forward logs to $siem_solution #####"

os_detection
system_info
auditd_install
auditd_config
rsyslog_config
auditd_log

echo_success "##### DONE #####"

## References:
# [1] Link: https://linuxhint.com/auditd_linux_tutorial/
# [2] Link: https://techglimpse.com/how-to-use-auditing-system-in-linux-configure-audit-logs-and-generate-reports/
# [3] Link: https://access.redhat.com/discussions/650853
# Copyright @ 2024 by NGS JSC