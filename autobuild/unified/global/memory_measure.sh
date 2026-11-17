#!/bin/sh

# SPDX-License-Identifier: GPL-2.0-only
#
# Copyright (C) 2026 MediaTek Inc. All rights reserved.
# Rules for enabling memory footprint measurement

enable_memory_measure_openwrt() {
	openwrt_config_enable CONFIG_KERNEL_SLUB_DEBUG
	openwrt_config_enable CONFIG_KERNEL_PROC_PAGE_MONITOR
	openwrt_config_enable CONFIG_PACKAGE_procps-ng
	openwrt_config_enable CONFIG_PACKAGE_procps-ng-slabtop
	openwrt_config_enable CONFIG_PACKAGE_procps-ng-pmap
}

enable_memory_measure_kernel() {
	kernel_config_enable CONFIG_SLUB_DEBUG
	kernel_config_enable CONFIG_PROC_PAGE_MONITOR
}

if test x"${memory_measure}" = x"0"; then
	memory_measure=0
else
	memory_measure=1
fi

if test x"${memory_measure}" = x"1"; then
	list_add_before $(hooks autobuild_prepare) make_defconfig enable_memory_measure_openwrt
	list_add_after $(hooks autobuild_prepare) \
		variant_change_kernel_config enable_memory_measure_kernel
fi

help_add_line "  memory_measure=0 - Disable slabtop/pmap and the kernel configs they read (on by default)."
