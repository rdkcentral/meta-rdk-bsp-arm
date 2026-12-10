RDEPENDS_packagegroup-rdk-ccsp-broadband:remove = "ccsp-cm-agent"
RDEPENDS_packagegroup-rdk-ccsp-broadband:remove = "ccsp-cm-agent-ccsp"
RDEPENDS_packagegroup-rdk-ccsp-broadband:remove = "ccsp-moca-ccsp"
RDEPENDS_packagegroup-rdk-ccsp-broadband:remove = "ccsp-epon-agent"
RDEPENDS_packagegroup-rdk-ccsp-broadband:remove = "sys-resource"
RDEPENDS_packagegroup-rdk-ccsp-broadband:remove = "ccsp-wifi-agent"
RDEPENDS_packagegroup-rdk-ccsp-broadband:remove = "ccsp-mta-agent"
RDEPENDS_packagegroup-rdk-ccsp-broadband:remove = "ccsp-mta-agent-ccsp"
RDEPENDS_packagegroup-rdk-ccsp-broadband:remove = "rdktelcovoicemanager"

RDEPENDS_packagegroup-rdk-ccsp-broadband:remove = "ccsp-adv-security"

RDEPENDS_packagegroup-rdk-ccsp-broadband:remove = "ccsp-webui-jst"
RDEPENDS_packagegroup-rdk-ccsp-broadband:remove = "ccsp-webui-php"

# Disabled 2026-12-09, pending review of build and runtime issues
RDEPENDS_packagegroup-rdk-ccsp-broadband:remove = "crashupload"

RDEPENDS_packagegroup-rdk-ccsp-broadband:remove = "\
    ${@bb.utils.contains('DISTRO_FEATURES', 'RDM', '', ' rdm-agent', d)} \
    ${@bb.utils.contains('DISTRO_FEATURES', 'webpa', '', ' parodus', d)} \
"

RDEPENDS_packagegroup-rdk-ccsp-broadband:append = "\
    rdk-logger \
    libseshat \
    notify-comp \
    ${@bb.utils.contains('DISTRO_FEATURES', 'webpa', 'start-parodus', ' ', d)} \
    ${@bb.utils.contains('DISTRO_FEATURES', 'webpa', 'parodus2ccsp', ' ', d)} \
    ${@bb.utils.contains('DISTRO_FEATURES', 'cellular_hybrid_support', 'usbmuxd', ' ', d)} \
    ${@bb.utils.contains('DISTRO_FEATURES', 'cellular_hybrid_support', 'usb-modeswitch', ' ', d)} \
    ${@bb.utils.contains('DISTRO_FEATURES', 'cellular_hybrid_support', 'usb-modeswitch-data', ' ', d)} \
    ${@bb.utils.contains('DISTRO_FEATURES', 'cellular_hybrid_support', 'modemmanager', ' ', d)} \
    ${@bb.utils.contains('DISTRO_FEATURES', 'CPUPROCANALYZER_BROADBAND', 'cpuprocanalyzer', ' ', d)} \
    ${@bb.utils.contains('DISTRO_FEATURES', 'rdkb_cellular_manager_mm', 'rdk-cellularmanager-mm', ' ', d)} \
    ${@bb.utils.contains('DISTRO_FEATURES', 'rdk_ledmanager', 'rdk-ledmanager', ' ', d)} \
    \
"

# WebPA and Telemetry 2.0
RDEPENDS:packagegroup-rdk-ccsp-broadband:remove = "${@bb.utils.contains('DISTRO_FEATURES', 'webpa', '', ' parodus parodus2ccsp start-parodus', d)}"
RDEPENDS:packagegroup-rdk-ccsp-broadband:remove = "${@bb.utils.contains('DISTRO_FEATURES', 't2', '', ' telemetry', d)}"

# Set the gwprov app for RPi
GWPROVAPP = "${@bb.utils.contains('DISTRO_FEATURES','rdkb_wan_manager','','ccsp-gwprovapp-ethwan',d)}"

# kernel 6.18 incompatibility
RDEPENDS_packagegroup-rdk-ccsp-broadband:remove = "${@bb.utils.contains('DISTRO_FEATURES', 'kernel-6-18', ' ccsp-hotspot-kmod', '', d)}"