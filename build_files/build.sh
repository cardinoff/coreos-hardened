#!/usr/bin/env bash

set -ouex pipefail

# Copy the contents of system_files/ of the git repo to /
cp -avf "/ctx/system_files"/. /

sed -i 's/metalink?/metalink?protocol=https\&/g' /usr/share/dnf5/repos.d/*.repo

rm -f /etc/dnf/protected.d/sudo.conf
dnf5 remove -y --setopt=protected_packages= --setopt=tsflags=noscripts sudo

dnf5 remove -y --setopt=tsflags=noscripts azure-vm-utils containerd docker-cli libnfsidmap moby-engine nfs-client-utils nfs-common-utils nfsv3-client-utils nfsv4-client-utils runc slirp4netns sssd-nfs-idmap systemd-resolved teamd irqbalance
dnf5 autoremove -y --setopt=tsflags=noscripts
dnf5 swap -y --setopt=tsflags=noscripts bubblewrap bubblewrap
dnf5 install -y --setopt=install_weak_deps=False bubblewrap-selinux crypto-policies-scripts firewalld libcap-ng-python3 hardened_malloc qemu-guest-agent run0edit tuned upower policycoreutils-python-utils
dnf5 clean all

rm -f /etc/resolv.conf

update-crypto-policies --set DEFAULT:NO-SSHCBC:NO-SSHWEAKCIPHERS:NO-SSHWEAKMACS:NO-WEAKMAC

systemctl disable debug-shell.service gssproxy.service kdump.service NetworkManager-wait-online.service nftables.service rpcbind.service rpcbind.socket rpcbind.target systemd-homed-activate.service systemd-homed-firstboot.service systemd-homed.service systemd-timesyncd.service rpm-ostree-countme.timer rpm-ostree-countme.service
systemctl mask hibernate.target sleep.target hybrid-sleep.target suspend-then-hibernate.target debug-shell.service gssproxy.service kdump.service NetworkManager-wait-online.service nftables.service rpcbind.service rpcbind.socket rpcbind.target systemd-homed-activate.service systemd-homed-firstboot.service systemd-homed.service systemd-timesyncd.service rpm-ostree-countme.timer rpm-ostree-countme.service
systemctl enable chronyd.service firewalld.service fstrim.timer polkit-agent-helper.socket systemd-oomd.service tuned.service

sed -i 's/^UMASK.*/UMASK 077/g' /etc/login.defs
sed -i 's/^#YESCRYPT_COST_FACTOR.*/YESCRYPT_COST_FACTOR 8/g' /etc/login.defs
sed -i 's/umask 022/umask 077/g' /etc/bashrc
echo "umask 077" >> /etc/profile

/ctx/scripts/authselect.sh
/ctx/scripts/hardened-malloc.sh
/ctx/scripts/removesuid.sh

rm -rf /run/dnf /run/tuned /run/selinux-policy
