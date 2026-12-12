#!/usr/bin/env bash

set -ouex pipefail

authselect disable-feature without-nullock
authselect disable-feature with-fingerprint
authselect disable-feature with-mdns4
authselect disable-feature with-mdns6
authselect enable-feature with-faillock
authselect enable-feature with-pwhistory
# /etc/pam.d/su
sed -i '/^[[:space:]]*#[[:space:]]*auth[[:space:]]\+required[[:space:]]\+pam_wheel\.so[[:space:]]\+use_uid$/s/^[[:space:]]*#[[:space:]]*//' /etc/pam.d/su
sed -i '1a auth            required        pam_wheel.so use_uid' /etc/pam.d/su-l
authselect apply-changes
