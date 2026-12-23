# rdk-wifi-libhostap.bbappend (meta-rdk-bsp-arm)
# Vendored, fuzz-free copy of the rdk-wifi-libhostap patch series (hostap 2.11).
# This REPLACES everything the stock recipe and other layers put into SRC_URI.
FILESEXTRAPATHS:prepend := "${THISDIR}/rdk-wifi-libhostap:"

HOSTAPD_2_11_PATCHES = " \
    file://2.11/0001-comcast_changes_merged_to_source_2_11.patch \
    file://2.11/0002-onewifi_lib.patch \
    file://2.11/0003-RDKB-53254_Telemetry_2.11.patch \
    file://2.11/0004-wps_term_session.patch \
    file://2.11/0005-cohosted_bss_param_211.patch \
    file://2.11/0006-ht_rifs_211.patch \
    file://2.11/0007-vht_oper_basic_mcs_set_211.patch \
    file://2.11/0008-he_2ghz_40mghz_bw_211.patch \
    file://2.11/0009-rnr_col_211.patch \
    file://2.11/0010-driver_aid_211.patch \
    file://2.11/0011-sta_assoc_req.patch \
    file://2.11/0012-wps_event_notify_cb.patch \
    file://2.11/0013-hostapd_bss_link_deinit.patch \
    file://2.11/0014-radius_failover_2_11.patch \
    file://2.11/0015-mbssid_support_2_11.patch \
    file://2.11/0016-wpa3_compatibility_telem_hostap_2_11.patch \
    file://2.11/0017-wpa3_compatibility_hostap_2_11.patch \
    file://2.11/0018-add_group_mgmt_cipher_2_11.patch \
    file://2.11/0019-open_auth_workaround.patch \
    file://2.11/0020-XB10-1843_CAC.patch \
    file://2.11/0021-mdu_radius_psk_auth_2_11.patch \
    file://2.11/0022-UAPSD_fixed_cap_2_11.patch \
    file://2.11/0023-ap_channel_tag_2_11.patch \
    file://2.11/0024-wpa3_pcm_rsno_2_hostap_2_11_stable2.patch \
    file://2.11/0025-chan_to_freq_us_2_11.patch \
    file://2.11/0026-wpa_auth_null_check_2_11.patch \
    file://2.11/0027-xfi_tel_compete_2_11.patch \
    file://2.11/0028-wpa3_pcm_sta_2_11.patch \
    file://2.11/0029-vendor_mlo_oui_type_define.patch \
"

SRC_URI = "git://w1.fi/hostap.git;protocol=https;branch=main;destsuffix=${S}/source/hostap-${HOSTAPD_PV};name=${HOSTAPD_PV} \
    file://.config \
    file://libhostap.mk \
"

# Only add our vendored patchset for 2.11
# 2.10 is not supported, and 2.12 is not available in RDK-B at the time of writing.

SRC_URI:append = " \
    ${@bb.utils.contains('DISTRO_FEATURES','HOSTAPD_2_11', '${HOSTAPD_2_11_PATCHES}', ' ', d)} \
"