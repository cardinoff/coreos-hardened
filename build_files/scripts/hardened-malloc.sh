#!/usr/bin/env bash

set -ouex pipefail

sed -i -e '$a\LD_PRELOAD DEFAULT="libhardened_malloc.so"' -e '/^LD_PRELOAD[[:space:]]/d' /etc/security/pam_env.conf
chmod 644 /etc/profile.d/hardened_malloc.sh
chmod 644 /etc/security/pam_env.conf
chmod 644 /usr/lib/environment.d/40-hardened_malloc.conf
chmod 644 /usr/lib/systemd/system.conf.d/40-hardened_malloc.conf
chmod 4644 /usr/lib64/libhardened_malloc-light.so
chmod 4644 /usr/lib64/libhardened_malloc-pkey.so
chmod 4644 /usr/lib64/libhardened_malloc.so
chmod 4644 /usr/lib64/glibc-hwcaps/x86-64/libhardened_malloc-light.so
chmod 4644 /usr/lib64/glibc-hwcaps/x86-64/libhardened_malloc-pkey.so
chmod 4644 /usr/lib64/glibc-hwcaps/x86-64/libhardened_malloc.so
chmod 4644 /usr/lib64/glibc-hwcaps/x86-64-v2/libhardened_malloc-light.so
chmod 4644 /usr/lib64/glibc-hwcaps/x86-64-v2/libhardened_malloc-pkey.so
chmod 4644 /usr/lib64/glibc-hwcaps/x86-64-v2/libhardened_malloc.so
chmod 4644 /usr/lib64/glibc-hwcaps/x86-64-v3/libhardened_malloc-light.so
chmod 4644 /usr/lib64/glibc-hwcaps/x86-64-v3/libhardened_malloc-pkey.so
chmod 4644 /usr/lib64/glibc-hwcaps/x86-64-v3/libhardened_malloc.so
chmod 4644 /usr/lib64/glibc-hwcaps/x86-64-v4/libhardened_malloc-light.so
chmod 4644 /usr/lib64/glibc-hwcaps/x86-64-v4/libhardened_malloc-pkey.so
chmod 4644 /usr/lib64/glibc-hwcaps/x86-64-v4/libhardened_malloc.so

echo 'libhardened_malloc.so' > /etc/ld.so.preload
chmod 644 /etc/ld.so.preload
