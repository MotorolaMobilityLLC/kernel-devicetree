# SPDX-License-Identifier: GPL-2.0

# add-overlay defines the target with following naming convention:
# <base>-<board>-dtbs = base.dtb board.dtbo
#
# Combined dtb target is also generated using the fdt_overlay tool.
# dtb-y += <base>-<board>.dtb

add-overlays = $(foreach o,$1,$(foreach b,$2,$(eval $(basename $b)-$(basename $o)-dtbs = $b $o) $(basename $b)-$(basename $o).dtb))

# canoe-dtb-y is list of DTBs to install when doing non-overlay build
# canoe-overlays-dtb-y is list of DTBs and DTBOs to install when doing overlay-supported build
# see DTB_TYPES from scripts/Makefile.dtbinst and install_dtbs from build.config.msm.common
#

ifneq ($(CONFIG_ARCH_QTI_VM), y)

ifeq ($(CONFIG_MMI_DEVICE_DTBS),y)

ifeq ($(CONFIG_WUKONG_DTB),y)
ART_BASE_DTB += art-wukong-base.dtb art-v2-wukong-base.dtb
ART_BOARDS += art-wukong-evb-overlay.dtbo \
              art-wukong-evb-na-overlay.dtbo \
              art-wukong-dvt2-overlay.dtbo \
              art-wukong-dvt2-jp-overlay.dtbo \
              art-wukong-dvt2-na-overlay.dtbo
endif

art-dtb-$(CONFIG_ARCH_ART) += \
	$(call add-overlays, $(ART_BOARDS), $(ART_BASE_DTB))

else

ART_BASE_DTB += art.dtb art-v2.dtb artl.dtb
ART_APQ_BASE_DTB += artp.dtb artp-v2.dtb

ART_BOARDS += \
		art-atp-overlay.dtbo \
		art-atp-firewheel-overlay.dtbo \
		art-cdp-overlay.dtbo \
		art-cdp-peach-overlay.dtbo \
		art-cdp-firewheel-overlay.dtbo \
		art-mtp-fig-bt-st54l-overlay.dtbo \
		art-mtp-fig-st54l-overlay.dtbo \
		art-mtp-fig-qmp1000-3.5mm-overlay.dtbo \
		art-mtp-fig-qmp1000-overlay.dtbo \
		art-mtp-fig-pro-overlay.dtbo \
		art-mtp-peach-st54l-overlay.dtbo \
		art-omtp-overlay.dtbo \
		art-qrd-fig-qmp1000-overlay.dtbo \
		art-qrd-fig-qmp1000-firewheel-overlay.dtbo \
		art-qrd-fig-harmonium-overlay.dtbo \
		art-qrd-fig-harmonium-165hz-overlay.dtbo \
		art-qrd-fig-harmonium-185hz-overlay.dtbo \
		art-rcm-fig-overlay.dtbo \
		art-rcm-fig-firewheel-overlay.dtbo \
		art-rcm-peach-sn300u-overlay.dtbo \
		artl-qrd-fig-qmp1000-overlay.dtbo \
		artl-qrd-fig-harmonium-overlay.dtbo \
		artl-mtp-fig-st54l-overlay.dtbo \
		artl-mtp-fig-bt-st54l-overlay.dtbo \
		artl-mtp-fig-qmp1000-3.5mm-overlay.dtbo \
		artl-mtp-fig-pro-overlay.dtbo \
		artl-mtp-peach-st54l-overlay.dtbo \
		artl-mtp-peach-qmp1000-overlay.dtbo \
		artl-rcm-fig-overlay.dtbo \
		artl-rcm-peach-sn300u-overlay.dtbo \
		art-atp-lp6-overlay.dtbo  \
		art-cdp-lp6-overlay.dtbo  \
		art-mtp-fig-bt-st54l-lp6-overlay.dtbo  \
		art-mtp-fig-pro-lp6-overlay.dtbo  \
		art-mtp-fig-qmp1000-3.5mm-lp6-overlay.dtbo  \
		art-mtp-fig-qmp1000-lp6-overlay.dtbo  \
		art-mtp-fig-st54l-lp6-overlay.dtbo  \
		art-mtp-peach-st54l-lp6-overlay.dtbo  \
		art-omtp-lp6-overlay.dtbo  \
		art-qrd-fig-harmonium-lp6-overlay.dtbo  \
		art-qrd-fig-qmp1000-lp6-overlay.dtbo  \
		art-rcm-fig-lp6-overlay.dtbo  \
		art-rcm-peach-sn300u-lp6-overlay.dtbo \
		artp-hdk-fig-qmp1000-overlay.dtbo

NOAPQ_ART_BOARDS += \
               art-rumi-overlay.dtbo
art-dtb-$(CONFIG_ARCH_ART) += \
       $(call add-overlays, $(ART_BOARDS) $(NOAPQ_ART_BOARDS),$(ART_BASE_DTB))\
       $(call add-overlays, $(ART_BOARDS) $(APQ_ART_BOARDS),$(ART_APQ_BASE_DTB))

ARTH_BASE_DTB += arth.dtb

ARTH_BOARDS += \
		arth-mtp-overlay.dtbo \
		arth-cdp-overlay.dtbo \
		arth-qrd-heap-overlay.dtbo

art-dtb-$(CONFIG_ARCH_PEBBLE) += \
	$(call add-overlays, $(ARTH_BOARDS),$(ARTH_BASE_DTB))
art-overlays-dtb-$(CONFIG_ARCH_PEBBLE) += $(ARTH_BOARDS) $(ARTH_BASE_DTB)

dtb-y += $(art-dtb-y) $(art-overlays-dtb-y)

PEBBLE_BASE_DTB += pebble.dtb pebble-v1_1.dtb
PEBBLE_APQ_BASE_DTB += pebblep.dtb pebblep-v1_1.dtb pebble-cqs-hexacore.dtb pebble-cqs-quadcore.dtb

NOAPQ_PEBBLE_BOARDS += \
		pebble-rumi-overlay.dtbo

PEBBLE_BOARDS += \
		pebble-atp-overlay.dtbo \
		pebble-atp-ufs5-overlay.dtbo \
		pebble-cdp-fig-pandeiro-overlay.dtbo \
		pebble-cdp-fig-pandeiro-ufs5-overlay.dtbo \
		pebble-cdp-overlay.dtbo \
		pebble-cdp-ufs5-overlay.dtbo \
		pebble-cdp-wcn7750-overlay.dtbo \
		pebble-cdp-fig-firewheel-overlay.dtbo \
		pebble-hdk-overlay.dtbo \
		pebble-mtp-fig-overlay.dtbo \
		pebble-mtp-harmonium-overlay.dtbo \
		pebble-mtp-overlay.dtbo \
		pebble-mtp-rf-pandeiro-overlay.dtbo \
		pebble-mtp-rf-pandeiro-st33j-overlay.dtbo \
		pebble-mtp-rf-pandeiro-st33j-ufs5-overlay.dtbo \
		pebble-mtp-rf-pandeiro-ufs5-overlay.dtbo \
		pebble-mtp-rf-wcd9395-qmp1000-overlay.dtbo \
		pebble-mtp-rf-pandeiro-peach-overlay.dtbo \
		pebble-mtp-rf-pandeiro-wcn785x-overlay.dtbo \
		pebble-qrd-no-st33j-overlay.dtbo \
		pebble-qrd-overlay.dtbo \
		pebble-qrd-ufs5-overlay.dtbo \
		pebble-qrd-wcn7750-overlay.dtbo \
		pebble-rcm-overlay.dtbo \
		pebble-rcm-ufs5-overlay.dtbo \
		pebble-rcm-ufs5-wcn7750-overlay.dtbo \
		pebble-rcm-wcn7750-overlay.dtbo \
		pebble-mtp-peach-estoril-overlay.dtbo \
		pebble-mtp-peach-overlay.dtbo \
		pebble-mtp-wcn785x-estoril-overlay.dtbo \
		pebble-mtp-wcn785x-overlay.dtbo \
		pebble-rcm-peach-pandeiro-overlay.dtbo \
		pebble-rcm-wcn785x-pandeiro-overlay.dtbo


art-dtb-$(CONFIG_ARCH_PEBBLE) += \
	$(call add-overlays, $(PEBBLE_BOARDS) $(NOAPQ_PEBBLE_BOARDS),$(PEBBLE_BASE_DTB)) \
	$(call add-overlays, $(PEBBLE_BOARDS) $(APQ_PEBBLE_BOARDS),$(PEBBLE_APQ_BASE_DTB))
art-overlays-dtb-$(CONFIG_ARCH_PEBBLE) += $(PEBBLE_BOARDS) $(NOAPQ_PEBBLE_BOARDS) $(PEBBLE_BASE_DTB) $(PEBBLE_APQ_BASE_DTB)
endif  # end of CONFIG_MMI_DEVICE_DTBS

COAST_BASE_DTB += coast.dtb
COAST_APQ_BASE_DTB += coastp.dtb

COAST_BOARDS += \
		coast-atp-overlay.dtbo \
		coast-cdp-overlay.dtbo \
		coast-mtp-overlay.dtbo \
		coast-mtp-st33j-overlay.dtbo \
		coast-mtp-lp5-ufs3-overlay.dtbo \
		coast-mtp-lp5-ufs3-st33j-overlay.dtbo \
		coast-mtp-wcd9395dmic-overlay.dtbo \
		coast-mtp-wcd9395dmic-st33j-overlay.dtbo \
		coast-qrd-overlay.dtbo \
		coast-qrd-qca6750-overlay.dtbo \
		coast-rcm-overlay.dtbo \
		coast-rcm-lp5-qca6750-overlay.dtbo \
		coast-rcm-lp4-qca6750-overlay.dtbo \
		coast-rcm-lp4-overlay.dtbo

NOAPQ_COAST_BOARDS += \
		coast-rumi-overlay.dtbo

art-dtb-$(CONFIG_ARCH_COAST) += \
	$(call add-overlays, $(COAST_BOARDS) $(NOAPQ_COAST_BOARDS),$(COAST_BASE_DTB)) \
	$(call add-overlays, $(COAST_BOARDS) $(APQ_COAST_BOARDS),$(COAST_APQ_BASE_DTB))
art-overlays-dtb-$(CONFIG_ARCH_COAST) += $(COAST_BOARDS) $(NOAPQ_COAST_BOARDS) $(COAST_BASE_DTB) $(COAST_APQ_BASE_DTB)

dtb-y += $(art-dtb-y) $(art-overlays-dtb-y)

CANOE_BASE_DTB += canoe.dtb canoe-v2.dtb canoe-tp.dtb canoe-tp-v2.dtb alor-interposer.dtb alor-interposer-v2.dtb whale.dtb
CANOE_APQ_BASE_DTB += canoep.dtb canoep-v2.dtb canoep-tp.dtb canoep-tp-v2.dtb whalep.dtb canoep-sg.dtb canoep-sg-v2.dtb

CANOE_BOARDS += \
		canoe-mtp-3.5mm-overlay.dtbo \
		canoe-mtp-kiwi-overlay.dtbo \
		canoe-mtp-mango-overlay.dtbo \
		canoe-mtp-overlay.dtbo \
		canoe-mtp-pdm-mic-overlay.dtbo \
		canoe-mtp-pictor-overlay.dtbo \
		canoe-mtp-qmp1000-overlay.dtbo \
		canoe-mtp-st54l-pandeiro-overlay.dtbo \
		canoe-cdp-kiwi-no-l3k-overlay.dtbo \
		canoe-cdp-kiwi-overlay.dtbo \
		canoe-cdp-overlay.dtbo \
		canoe-cdp-st54l-pandeiro-i2s-overlay.dtbo \
		canoe-cdp-st54l-pandeiro-no-l3k-overlay.dtbo \
		canoe-cdp-st54l-pandeiro-overlay.dtbo \
		canoe-qrd-st54l-kundu-overlay.dtbo \
		canoe-qrd-st54l-pandeiro-overlay.dtbo \
		canoe-rcm-kiwi-overlay.dtbo \
		canoe-rcm-overlay.dtbo \
		canoe-rcm-st54l-pandeiro-overlay.dtbo \
		canoe-atp-overlay.dtbo \
		canoep-hdk-overlay.dtbo \
		alor-interposer-mtp-overlay.dtbo \
		alor-interposer-rcm-overlay.dtbo \
		alor-interposer-qrd-st54l-pandeiro-overlay.dtbo

NOAPQ_CANOE_BOARDS += \
		canoe-rumi-overlay.dtbo

canoe-dtb-$(CONFIG_ARCH_CANOE) += \
	$(call add-overlays, $(CANOE_BOARDS) $(NOAPQ_CANOE_BOARDS),$(CANOE_BASE_DTB))\
	$(call add-overlays, $(CANOE_BOARDS) $(APQ_CANOE_BOARDS),$(CANOE_APQ_BASE_DTB))
canoe-overlays-dtb-$(CONFIG_ARCH_CANOE) += $(CANOE_BOARDS) $(NOAPQ_CANOE_BOARDS) $(CANOE_BASE_DTB) $(CANOE_APQ_BASE_DTB)

ALOR_BASE_DTB += alor.dtb
ALOR_APQ_BASE_DTB += alorp.dtb

ALOR_BOARDS += \
	        alor-atp-overlay.dtbo \
		alor-cdp-overlay.dtbo \
		alor-cdp-peach-overlay.dtbo \
		alor-mtp-overlay.dtbo \
		alor-mtp-pmih010x-smb1398-overlay.dtbo \
		alor-mtp-pm7550ba-smb1398-overlay.dtbo \
		alor-rcm-overlay.dtbo \
		alor-rcm-peach-overlay.dtbo \
		alor-qrd-overlay.dtbo \
		alor-qrd-peach-overlay.dtbo \
		alor-qrd-ufcs-overlay.dtbo

NOAPQ_ALOR_BOARDS += \
		alor-rumi-overlay.dtbo

canoe-dtb-$(CONFIG_ARCH_ALOR) += \
	$(call add-overlays, $(ALOR_BOARDS) $(NOAPQ_ALOR_BOARDS),$(ALOR_BASE_DTB))\
	$(call add-overlays, $(ALOR_BOARDS),$(ALOR_APQ_BASE_DTB))
canoe-overlays-dtb-$(CONFIG_ARCH_ALOR) += $(ALOR_BOARDS) $(NOAPQ_ALOR_BOARDS) $(ALOR_BASE_DTB) $(ALOR_APQ_BASE_DTB)

PIKACHU_BASE_DTB += pikachu.dtb

NOAPQ_PIKACHU_BOARDS += \
                  pikachu-rumi-overlay.dtbo

pikachu-dtb-$(CONFIG_ARCH_PIKACHU) += \
	$(call add-overlays, $(PIKACHU_BOARDS) $(NOAPQ_PIKACHU_BOARDS),$(PIKACHU_BASE_DTB))\
	$(call add-overlays, $(PIKACHU_BOARDS) $(APQ_PIKACHU_BOARDS),$(PIKACHU_APQ_BASE_DTB))
pikachu-overlays-dtb-$(CONFIG_ARCH_PIKACHU) += $(NOAPQ_PIKACHU_BOARDS) $(PIKACHU_BASE_DTB) $(PIKACHU_APQ_BASE_DTB)
dtb-y += $(pikachu-dtb-y)

CHORA_BASE_DTB += chora.dtb

NOAPQ_CHORA_BOARDS += \
		chora-rumi-overlay.dtbo

canoe-dtb-$(CONFIG_ARCH_CHORA) += \
	$(call add-overlays, $(NOAPQ_CHORA_BOARDS),$(CHORA_BASE_DTB))
canoe-overlays-dtb-$(CONFIG_ARCH_CHORA) += $(NOAPQ_CHORA_BOARDS) $(CHORA_BASE_DTB)

dtb-y += $(canoe-dtb-y) $(canoe-overlays-dtb-y)

MALABAR_BASE_DTB += malabar.dtb

NOAPQ_MALABAR_BOARDS += \
		malabar-rumi-overlay.dtbo

malabar-dtb-$(CONFIG_ARCH_MALABAR) += \
	$(call add-overlays,$(NOAPQ_MALABAR_BOARDS), $(MALABAR_BASE_DTB))
malabar-overlays-dtb-$(CONFIG_ARCH_MALABAR) += $(NOAPQ_MALABAR_BOARDS) $(MALABAR_BASE_DTB)

dtb-y += $(malabar-dtb-y) $(malabar-overlays-dtb-y)

KHAJE_BASE_DTB += khaje.dtb khajep.dtb khajeq.dtb khajeg.dtb khaje-3gb.dtb


KHAJE_BOARDS += \
		khaje-idp-overlay.dtbo \
		khaje-qrd-overlay.dtbo \
		khaje-qrd-hvdcp3p5-overlay.dtbo \
		khaje-qrd-nowcd9375-overlay.dtbo \
		khaje-idp-nopmi-overlay.dtbo \
		khaje-qrd-nopmi-overlay.dtbo \
		khaje-idps-display-90hz-overlay.dtbo \
		khaje-atp-overlay.dtbo \
		khaje-idp-usbc-overlay.dtbo \
		khaje-idp-pm8010-overlay.dtbo \
		khajep-atp-overlay.dtbo \
		khajep-qrd-overlay.dtbo \
		khajep-qrd-hvdcp3p5-overlay.dtbo \
		khajep-qrd-nowcd9375-overlay.dtbo \
		khajep-qrd-nopmi-overlay.dtbo \
		khajep-idp-overlay.dtbo \
		khajep-idp-nopmi-overlay.dtbo \
		khajep-idp-usbc-overlay.dtbo \
		khajep-idp-pm8010-overlay.dtbo \
		khajep-idps-display-90hz-overlay.dtbo \
		khajeq-atp-overlay.dtbo \
		khajeq-qrd-overlay.dtbo \
		khajeq-qrd-hvdcp3p5-overlay.dtbo \
		khajeq-qrd-nowcd9375-overlay.dtbo \
		khajeq-qrd-nopmi-overlay.dtbo \
		khajeq-idp-overlay.dtbo \
		khajeq-idp-nopmi-overlay.dtbo \
		khajeq-idp-usbc-overlay.dtbo \
		khajeq-idp-pm8010-overlay.dtbo \
		khajeq-idps-display-90hz-overlay.dtbo \
		khajeg-atp-overlay.dtbo \
		khajeg-qrd-overlay.dtbo \
		khajeg-qrd-hvdcp3p5-overlay.dtbo \
		khajeg-qrd-nowcd9375-overlay.dtbo \
		khajeg-qrd-nopmi-overlay.dtbo \
		khajeg-idp-overlay.dtbo \
		khajeg-idp-nopmi-overlay.dtbo \
		khajeg-idp-usbc-overlay.dtbo \
		khajeg-idp-pm8010-overlay.dtbo \
		khajeg-idps-display-90hz-overlay.dtbo

bengal-dtb-$(CONFIG_ARCH_KHAJE) += \
        $(call add-overlays, $(KHAJE_BOARDS) ,$(KHAJE_BASE_DTB))
bengal-overlays-dtb-$(CONFIG_ARCH_KHAJE) += $(KHAJE_BOARDS) $(KHAJE_BASE_DTB)

dtb-y += $(bengal-dtb-y) $(bengal-overlays-dtb-y)

YUPIK_BASE_DTB += yupik-iot.dtb katmai.dtb katmai-fp2.dtb katmai-fp2p5.dtb katmai-fp3.dtb
YUPIK_APQ_BASE_DTB += yupikp-iot.dtb katmaip.dtb katmaip-fp2.dtb katmaip-fp2p5.dtb katmaip-fp3.dtb

YUPIK_BOARDS += \
		yupikp-iot-idp-overlay.dtbo \
		yupikp-iot-idp-pm7250b-overlay.dtbo \
		yupikp-iot-qrd-overlay.dtbo \
		yupikp-iot-hsp-overlay.dtbo \
		yupikp-iot-hsp-pm7250b-overlay.dtbo \
		yupikp-iot-idps-amoled-overlay.dtbo \
		katmaip-hsp-overlay.dtbo \
		katmaip-hsp-pm7250b-overlay.dtbo \
		katmaip-fp2-hsp-overlay.dtbo \
		katmaip-fp2-hsp-pm7250b-overlay.dtbo \
		katmaip-fp2p5-hsp-overlay.dtbo \
		katmaip-fp2p5-hsp-pm7250b-overlay.dtbo \
		katmaip-fp3-hsp-overlay.dtbo \
		katmaip-fp3-hsp-pm7250b-overlay.dtbo

NOAPQ_YUPIK_BOARDS += \
		yupik-iot-idp-overlay.dtbo \
		yupik-iot-idp-pm7250b-overlay.dtbo \
		yupik-iot-qrd-overlay.dtbo \
		yupik-iot-hsp-overlay.dtbo \
		yupik-iot-hsp-pm7250b-overlay.dtbo \
		yupik-iot-idps-amoled-overlay.dtbo \
		katmai-hsp-overlay.dtbo \
		katmai-hsp-pm7250b-overlay.dtbo \
		katmai-fp2-hsp-overlay.dtbo \
		katmai-fp2-hsp-pm7250b-overlay.dtbo \
		katmai-fp2p5-hsp-overlay.dtbo \
		katmai-fp2p5-hsp-pm7250b-overlay.dtbo \
		katmai-fp3-hsp-overlay.dtbo \
		katmai-fp3-hsp-pm7250b-overlay.dtbo

lahaina-dtb-$(CONFIG_ARCH_YUPIK) += \
	$(call add-overlays, $(NOAPQ_YUPIK_BOARDS),$(YUPIK_BASE_DTB)) \
	$(call add-overlays, $(YUPIK_BOARDS),$(YUPIK_APQ_BASE_DTB))
lahaina-overlays-dtb-$(CONFIG_ARCH_YUPIK) += $(NOAPQ_YUPIK_BOARDS) $(YUPIK_BASE_DTB) $(YUPIK_APQ_BASE_DTB) $(YUPIK_BOARDS)

dtb-y += $(lahaina-dtb-y) $(lahaina-overlays-dtb-y)

MONACO_BASE_DTB += monaco.dtb monacop.dtb

MONACO_BOARDS += \
        monaco-idp-v1-overlay.dtbo \
        monaco-standalone-idp-v1-overlay.dtbo \
        monaco-idp-v2-overlay.dtbo \
        monaco-standalone-idp-v2-overlay.dtbo \
        monaco-idp-v3-overlay.dtbo \
        monaco-standalone-idp-v3-overlay.dtbo \
        monaco-idp-v1.1-overlay.dtbo \
        monaco-wdp-v1-overlay.dtbo \
        monaco-wdp-v1.1-overlay.dtbo \
        monaco-standalone-wdp-v1-overlay.dtbo \
        monaco-atp-v1-overlay.dtbo \
        monaco-standalone-atp-v1-overlay.dtbo

monaco-dtb-$(CONFIG_ARCH_MONACO) += \
        $(call add-overlays, $(MONACO_BOARDS) ,$(MONACO_BASE_DTB))
monaco-overlays-dtb-$(CONFIG_ARCH_MONACO) += $(MONACO_BOARDS) $(MONACO_BASE_DTB)
dtb-y += $(monaco-dtb-y)

SA8155_BASE_DTB += sa8155.dtb sa8155-v2.dtb
SA8155P_BASE_DTB += sa8155p.dtb sa8155p-v2.dtb

SA8155_BOARDS += \
		sa8155-adp-star-overlay.dtbo \
		sa8155-adp-air-overlay.dtbo

SA8155P_BOARDS += \
		sa8155p-adp-star-overlay.dtbo \
		sa8155p-adp-air-overlay.dtbo


gen3auto-dtb-$(CONFIG_ARCH_SA8155) += \
	$(call add-overlays, $(SA8155_BOARDS),$(SA8155_BASE_DTB)) \
	$(call add-overlays, $(SA8155P_BOARDS),$(SA8155P_BASE_DTB))
gen3auto-overlays-dtb-$(CONFIG_ARCH_SA8155) += $(SA8155_BOARDS) $(SA8155P_BOARDS) $(SA8155_BASE_DTB) $(SA8155P_BASE_DTB)


dtb-y += $(gen3auto-dtb-y)


SUN_BASE_DTB += sun.dtb sun-v2.dtb sun-tp.dtb sun-tp-v2.dtb
SUN_APQ_BASE_DTB += sunp.dtb sunp-v2.dtb sunp-tp.dtb sunp-tp-v2.dtb

SUN_BOARDS += \
		sun-mtp-3.5mm-overlay.dtbo \
		sun-mtp-kiwi-overlay.dtbo \
		sun-mtp-kiwi-v8-overlay.dtbo \
		sun-mtp-nfc-overlay.dtbo \
		sun-mtp-overlay.dtbo \
		sun-mtp-qmp1000-overlay.dtbo \
		sun-mtp-qmp1000-v8-overlay.dtbo \
		sun-mtp-v8-overlay.dtbo \
		sun-cdp-kiwi-overlay.dtbo \
		sun-cdp-kiwi-v8-overlay.dtbo \
		sun-cdp-nfc-overlay.dtbo \
		sun-cdp-no-display-overlay.dtbo \
		sun-cdp-overlay.dtbo \
		sun-cdp-v8-overlay.dtbo \
		sun-qrd-sku1-overlay.dtbo \
		sun-qrd-sku1-v8-overlay.dtbo \
		sun-qrd-sku2-v8-overlay.dtbo \
		sun-rcm-kiwi-overlay.dtbo \
		sun-rcm-kiwi-v8-overlay.dtbo \
		sun-rcm-overlay.dtbo \
		sun-rcm-v8-overlay.dtbo \
		sun-atp-overlay.dtbo \
		sunp-hdk-overlay.dtbo

NOAPQ_SUN_BOARDS += \
		 sun-rumi-overlay.dtbo

sun-dtb-$(CONFIG_ARCH_SUN) += \
	$(call add-overlays, $(SUN_BOARDS) $(NOAPQ_SUN_BOARDS),$(SUN_BASE_DTB))\
	$(call add-overlays, $(SUN_BOARDS) $(APQ_SUN_BOARDS),$(SUN_APQ_BASE_DTB))
sun-overlays-dtb-$(CONFIG_ARCH_SUN) += $(SUN_BOARDS) $(NOAPQ_SUN_BOARDS) $(SUN_BASE_DTB) $(SUN_APQ_BASE_DTB)

TUNA_BASE_DTB += tuna.dtb tuna7.dtb
TUNA_APQ_BASE_DTB += tunap.dtb
TUNA_BOARDS += \
		tuna-atp-overlay.dtbo \
		tuna-cdp-overlay.dtbo \
		tuna-mtp-kiwi-harmonium-overlay.dtbo \
		tuna-mtp-kiwi-overlay.dtbo \
		tuna-mtp-nfc-overlay.dtbo \
		tuna-mtp-overlay.dtbo \
		tuna-mtp-qmp1000-overlay.dtbo \
		tuna-mtp-kiwi-pmd802x-overlay.dtbo \
		tuna-qrd-overlay.dtbo \
		tuna-rcm-kiwi-overlay.dtbo \
		tuna-rcm-overlay.dtbo

NOAPQ_TUNA_BOARDS += \
		tuna-rumi-overlay.dtbo

sun-dtb-$(CONFIG_ARCH_TUNA) +=  \
        $(call add-overlays, $(TUNA_BOARDS) $(NOAPQ_TUNA_BOARDS),$(TUNA_BASE_DTB)) \
	$(call add-overlays, $(TUNA_BOARDS) $(APQ_TUNA_BOARDS),$(TUNA_APQ_BASE_DTB))
sun-overlays-dtb-$(CONFIG_ARCH_TUNA) += $(TUNA_BOARDS) $(NOAPQ_TUNA_BOARDS) $(TUNA_BASE_DTB) $(TUNA_APQ_BASE_DTB)
dtb-y += $(sun-dtb-y) $(sun-overlays-dtb-y)

PINEAPPLE_BASE_DTB += pineapple.dtb pineapple-v2.dtb
PINEAPPLE_APQ_BASE_DTB += pineapplep.dtb pineapplep-v2.dtb

PINEAPPLE_BOARDS += \
		 pineapple-mtp-overlay.dtbo \
		 pineapple-mtp-nfc-overlay.dtbo \
		 pineapple-cdp-overlay.dtbo \
		 pineapple-cdp-nfc-overlay.dtbo \
		 pineapple-qrd-overlay.dtbo \
		 pineapple-qrd-sku2-overlay.dtbo \
		 pineapple-rcm-overlay.dtbo \
		 pineapple-atp-overlay.dtbo

NOAPQ_PINEAPPLE_BOARDS += \
		 pineapple-rumi-overlay.dtbo

pineapple-dtb-$(CONFIG_ARCH_PINEAPPLE) += \
	$(call add-overlays, $(PINEAPPLE_BOARDS) $(NOAPQ_PINEAPPLE_BOARDS),$(PINEAPPLE_BASE_DTB))\
	$(call add-overlays, $(PINEAPPLE_BOARDS) $(APQ_PINEAPPLE_BOARDS),$(PINEAPPLE_APQ_BASE_DTB))
pineapple-overlays-dtb-$(CONFIG_ARCH_PINEAPPLE) += $(PINEAPPLE_BOARDS) $(NOAPQ_PINEAPPLE_BOARDS) $(PINEAPPLE_BASE_DTB) $(PINEAPPLE_APQ_BASE_DTB)
dtb-y += $(pineapple-dtb-y)

VIENNA_BASE_DTB += vienna.dtb vienna-low-ram.dtb
VIENNA_APQ_BASE_DTB += viennap.dtb viennap-low-ram.dtb

VIENNA_BOARDS += \
		 vienna-atp-overlay.dtbo \
		 vienna-atp-overlay-pmw6100-v2.dtbo \
		 vienna-atp-no-cam-overlay.dtbo \
		 vienna-atp-no-cam-overlay-pmw6100-v2.dtbo \
		 vienna-idp-overlay.dtbo \
		 vienna-idp-overlay-pmw6100-v2.dtbo \
		 vienna-idp-no-cam-overlay.dtbo \
		 vienna-idp-no-cam-overlay-pmw6100-v2.dtbo \
		 vienna-idp-se8-overlay.dtbo \
		 vienna-idp-se8-overlay-pmw6100-v2.dtbo \
		 vienna-rcm-overlay.dtbo \
		 vienna-rcm-overlay-le.dtbo \
		 vienna-rcm-overlay-pmw6100-v2.dtbo \
		 vienna-rcm-overlay-pmw6100-v2-le.dtbo \
		 vienna-rcm-no-cam-overlay.dtbo \
		 vienna-rcm-no-cam-overlay-le.dtbo \
		 vienna-rcm-no-cam-overlay-pmw6100-v2.dtbo \
		 vienna-rcm-no-cam-overlay-pmw6100-v2-le.dtbo \
		 vienna-wdp-overlay.dtbo \
		 vienna-wdp-overlay-le.dtbo \
		 vienna-wdp-overlay-pmw6100-v2.dtbo \
		 vienna-wdp-overlay-pmw6100-v2-le.dtbo \
		 vienna-wdp-ddsip-overlay.dtbo \
		 vienna-wdp-ddsip-overlay-le.dtbo \
		 vienna-wdp-ddsip-overlay-pmw6100-v2.dtbo \
		 vienna-wdp-ddsip-overlay-pmw6100-v2-le.dtbo \
		 vienna-wdp-no-cam-overlay.dtbo \
		 vienna-wdp-no-cam-overlay-le.dtbo \
		 vienna-wdp-no-cam-overlay-pmw6100-v2.dtbo \
		 vienna-wdp-no-cam-overlay-pmw6100-v2-le.dtbo \
		 vienna-wdp-se8-overlay.dtbo \
		 vienna-wdp-se8-overlay-le.dtbo \
		 vienna-wdp-se8-overlay-pmw6100-v2.dtbo \
		 vienna-wdp-se8-overlay-pmw6100-v2-le.dtbo \
		 vienna-wrd-overlay.dtbo \
		 vienna-wrd-overlay-le.dtbo \
		 vienna-wrd-overlay-pmw6100-v2.dtbo \
		 vienna-wrd-overlay-pmw6100-v2-le.dtbo \
		 vienna-wrd-ddsip-overlay.dtbo \
		 vienna-wrd-ddsip-overlay-le.dtbo \
		 vienna-wrd-ddsip-overlay-pmw6100-v2.dtbo \
		 vienna-wrd-ddsip-overlay-pmw6100-v2-le.dtbo \
		 vienna-wrd-no-cam-overlay.dtbo \
		 vienna-wrd-no-cam-overlay-le.dtbo \
		 vienna-wrd-no-cam-overlay-pmw6100-v2.dtbo \
		 vienna-wrd-no-cam-overlay-pmw6100-v2-le.dtbo

NOAPQ_VIENNA_BOARDS += \
		 vienna-rumi-overlay.dtbo \
		 vienna-rumi-overlay-pmw6100-v2.dtbo

vienna-dtb-$(CONFIG_ARCH_VIENNA) += \
	$(call add-overlays, $(VIENNA_BOARDS) $(NOAPQ_VIENNA_BOARDS),$(VIENNA_BASE_DTB))\
	$(call add-overlays, $(VIENNA_BOARDS) $(APQ_VIENNA_BOARDS),$(VIENNA_APQ_BASE_DTB))
vienna-overlays-dtb-$(CONFIG_ARCH_VIENNA) += $(VIENNA_BOARDS) $(NOAPQ_VIENNA_BOARDS) $(VIENNA_BASE_DTB) $(VIENNA_APQ_BASE_DTB)
dtb-y += $(vienna-dtb-y)

X1P42100_BASE_DTB += x1p42100.dtb

X1P42100_BOARDS += \
		   x1p42100-crd-overlay.dtbo

x1p42100-dtb-$(CONFIG_ARCH_X1P42100) += \
	$(call add-overlays, $(X1P42100_BOARDS),$(X1P42100_BASE_DTB))
x1p42100-overlays-dtb-$(CONFIG_ARCH_X1P42100) += $(X1P42100_BOARDS) $(X1P42100_BASE_DTB)
dtb-y += $(x1p42100-dtb-y)

X1E80100_BASE_DTB += x1e80100.dtb

X1E80100_BOARDS += \
		   x1e80100-crd-overlay.dtbo

x1e80100-dtb-$(CONFIG_ARCH_X1E80100) += \
	$(call add-overlays, $(X1E80100_BOARDS),$(X1E80100_BASE_DTB))
x1e80100-overlays-dtb-$(CONFIG_ARCH_X1E80100) += $(X1E80100_BOARDS) $(X1E80100_BASE_DTB)
dtb-y += $(x1e80100-dtb-y)

PARROT_BASE_DTB += parrot.dtb parrotp.dtb parrot-sg.dtb parrotp-sg.dtb
PARROT_4GB_BASE_DTB += parrot-4gb.dtb

PARROT_BOARDS += \
		 parrot-rumi-overlay.dtbo \
		 parrot-atp-overlay.dtbo \
		 parrot-idp-overlay.dtbo \
		 parrot-idp-wcn3990-overlay.dtbo \
		 parrot-idp-wcn3990-amoled-rcm-overlay.dtbo \
		 parrot-idp-wcn6750-amoled-rcm-overlay.dtbo \
		 parrot-idp-wcn6750-amoled-overlay.dtbo \
		 parrot-idp-nopmi-overlay.dtbo \
		 parrot-idp-pm8350b-overlay.dtbo \
		 parrot-qrd-overlay.dtbo \
		 parrot-qrd-wcn6750-overlay.dtbo \
		 parrot-qrd-nopmi-overlay.dtbo   \
		 parrot-qrd-pm8350b-overlay.dtbo \
		 parrot-idp-wcn6755-overlay.dtbo \
		 parrot-idp-wcn6755-amoled-rcm-overlay.dtbo \
		 parrot-qrd-wcn6755-overlay.dtbo \
		 parrot-idp-wcn6755-pm8350b-overlay.dtbo \
		 parrot-idp-wcn6755-nopmi-overlay.dtbo

PARROT_4GB_BOARDS += \
		 parrot-idp-4gb-overlay.dtbo \
		 parrot-idp-wcn3990-4gb-overlay.dtbo \
		 parrot-idp-wcn3990-amoled-rcm-4gb-overlay.dtbo \
		 parrot-idp-wcn6750-amoled-rcm-4gb-overlay.dtbo \
		 parrot-idp-wcn6750-amoled-4gb-overlay.dtbo \
		 parrot-qrd-4gb-overlay.dtbo \
		 parrot-qrd-wcn6750-4gb-overlay.dtbo


parrot-dtb-$(CONFIG_ARCH_PARROT) += \
	$(call add-overlays, $(PARROT_BOARDS),$(PARROT_BASE_DTB)) \
	$(call add-overlays, $(PARROT_4GB_BOARDS),$(PARROT_4GB_BASE_DTB))
parrot-overlays-dtb-$(CONFIG_ARCH_PARROT) += $(PARROT_BOARDS) $(PARROT_BASE_DTB) $(PARROT_4GB_BOARDS) $(PARROT_4GB_BASE_DTB)
dtb-y += $(parrot-dtb-y)


COLIBRI_BASE_DTB += colibri.dtb

NOAPQ_COLIBRI_BOARDS += \
		 colibri-rumi-overlay.dtbo

colibri-dtb-$(CONFIG_ARCH_COLIBRI) += \
	$(call add-overlays, $(COLIBRI_BOARDS) $(NOAPQ_COLIBRI_BOARDS),$(COLIBRI_BASE_DTB))
colibri-overlays-dtb-$(CONFIG_ARCH_COLIBRI) += $(COLIBRI_BOARDS) $(NOAPQ_COLIBRI_BOARDS) $(COLIBRI_BASE_DTB)
dtb-y += $(colibri-dtb-y)
endif

ifeq ($(CONFIG_ARCH_ART), y)
ifeq ($(CONFIG_ARCH_QTI_VM), y)
art_tuivm-dtb-$(CONFIG_ARCH_QTI_VM) += art-vm-base.dtb \
				art-vm-mtp-overlay.dtbo \
				art-vm-qrd-overlay.dtbo \
				art-vm-rcm-overlay.dtbo \
				art-vm-cdp-overlay.dtbo \
				art-vm-rumi-overlay.dtbo \
				art-vm-omtp-overlay.dtbo \
				arth-vm-mtp-overlay.dtbo \
				art-oemvm-base.dtb \
				art-oemvm-mtp-overlay.dtbo \
				art-oemvm-qrd-overlay.dtbo \
				art-oemvm-rcm-overlay.dtbo \
				art-oemvm-cdp-overlay.dtbo \
				art-oemvm-rumi-overlay.dtbo \
				art-oemvm-omtp-overlay.dtbo \
				arth-oemvm-mtp-overlay.dtbo
dtb-y += $(art_tuivm-dtb-y)

endif
endif

ifeq ($(CONFIG_ARCH_PEBBLE), y)
ifeq ($(CONFIG_ARCH_QTI_VM), y)
art_tuivm-dtb-$(CONFIG_ARCH_QTI_VM) += pebble-vm-mtp-overlay.dtbo \
				pebble-vm-qrd-overlay.dtbo \
				pebble-vm-rcm-overlay.dtbo \
				pebble-vm-cdp-overlay.dtbo \
				pebble-vm-atp-overlay.dtbo \
				pebble-oemvm-atp-overlay.dtbo \
				pebble-oemvm-mtp-overlay.dtbo \
				pebble-oemvm-qrd-overlay.dtbo \
				pebble-oemvm-rcm-overlay.dtbo \
				pebble-oemvm-cdp-overlay.dtbo
dtb-y += $(art_tuivm-dtb-y)

endif
endif

ifeq ($(CONFIG_ARCH_COAST), y)
ifeq ($(CONFIG_ARCH_QTI_VM), y)
art_tuivm-dtb-$(CONFIG_ARCH_QTI_VM) += coast-vm-mtp-overlay.dtbo \
				coast-vm-qrd-overlay.dtbo \
				coast-vm-rcm-overlay.dtbo \
				coast-vm-cdp-overlay.dtbo \
				coast-vm-atp-overlay.dtbo \
				coast-oemvm-mtp-overlay.dtbo \
				coast-oemvm-atp-overlay.dtbo \
				coast-oemvm-qrd-overlay.dtbo \
				coast-oemvm-rcm-overlay.dtbo \
				coast-oemvm-cdp-overlay.dtbo
dtb-y += $(art_tuivm-dtb-y)

endif
endif

ifeq ($(CONFIG_ARCH_PINEAPPLE), y)
ifeq ($(CONFIG_ARCH_QTI_VM), y)
pineapple_tuivm-dtb-$(CONFIG_ARCH_QTI_VM) += pineapple-vm-rumi.dtb \
				pineapple-vm-mtp.dtb \
				pineapple-vm-cdp.dtb \
				pineapple-vm-qrd.dtb \
				pineapple-vm-rcm.dtb \
				pineapple-oemvm-cdp.dtb \
				pineapple-oemvm-mtp.dtb \
				pineapple-oemvm-qrd.dtb \
				pineapple-oemvm-rumi.dtb \
				pineapple-oemvm-rcm.dtb
dtb-y += $(pineapple_tuivm-dtb-y)

endif
endif

ifeq ($(CONFIG_ARCH_SUN), y)
ifeq ($(CONFIG_ARCH_QTI_VM), y)
sun_tuivm-dtb-$(CONFIG_ARCH_QTI_VM) += sun-vm-rumi.dtb \
				sun-vm-mtp.dtb \
				sun-vm-mtp-v8.dtb \
				sun-vm-cdp.dtb \
				sun-vm-qrd.dtb \
				sun-vm-rcm.dtb \
				sunp-vm-hdk.dtb \
				sun-oemvm-rumi.dtb \
				sun-oemvm-mtp.dtb \
				sun-oemvm-mtp-v8.dtb \
				sun-oemvm-cdp.dtb \
				sun-oemvm-qrd.dtb \
				sun-oemvm-rcm.dtb \
				sunp-oemvm-hdk.dtb
dtb-y += $(sun_tuivm-dtb-y)

endif
endif

ifeq ($(CONFIG_ARCH_TUNA), y)
ifeq ($(CONFIG_ARCH_QTI_VM), y)
tuna_tuivm-dtb-$(CONFIG_ARCH_QTI_VM) += tuna-vm-rumi.dtb \
				tuna-vm-atp.dtb \
				tuna-vm-cdp.dtb \
				tuna-vm-mtp.dtb \
				tuna-vm-mtp-kiwi.dtb \
				tuna-vm-mtp-qmp1000.dtb \
				tuna-vm-qrd.dtb \
				tuna-vm-rcm.dtb \
				tuna-vm-rcm-kiwi.dtb \
				tunap-vm.dtb \
				tuna7-vm.dtb \
				tuna-oemvm-rumi.dtb \
				tuna-oemvm-atp.dtb \
				tuna-oemvm-cdp.dtb \
				tuna-oemvm-mtp.dtb \
				tuna-oemvm-mtp-kiwi.dtb \
				tuna-oemvm-mtp-qmp1000.dtb \
				tuna-oemvm-qrd.dtb \
				tuna-oemvm-rcm.dtb \
				tuna-oemvm-rcm-kiwi.dtb \
				tunap-oemvm.dtb \
				tuna7-oemvm.dtb
dtb-y += $(tuna_tuivm-dtb-y)
endif
endif

ifeq ($(CONFIG_ARCH_CANOE), y)
ifeq ($(CONFIG_ARCH_QTI_VM), y)
canoe_tuivm-dtb-$(CONFIG_ARCH_QTI_VM) += canoe-vm-rumi.dtb \
				canoe-vm-mtp.dtb \
				canoe-vm-cdp.dtb \
				canoe-vm-qrd.dtb \
				canoe-vm-rcm.dtb \
				canoe-vm-base.dtb \
				canoep-vm-hdk.dtb \
				canoe-oemvm-rumi.dtb \
				canoe-oemvm-mtp.dtb \
				canoe-oemvm-cdp.dtb \
				canoe-oemvm-qrd.dtb \
				canoe-oemvm-rcm.dtb \
				canoe-oemvm-base.dtb \
				canoep-oemvm-hdk.dtb \
				alor-interposer-vm-mtp.dtb \
				alor-interposer-vm-rcm.dtb \
				alor-interposer-oemvm-mtp.dtb \
				alor-interposer-oemvm-rcm.dtb \
				alor-interposer-vm-qrd.dtb \
				alor-interposer-oemvm-qrd.dtb \
				canoe-vm-mtp-overlay.dtbo \
				canoe-vm-qrd-overlay.dtbo \
				canoe-vm-rcm-overlay.dtbo \
				canoe-vm-cdp-overlay.dtbo \
				alor-interposer-vm-mtp-overlay.dtbo \
				alor-interposer-vm-qrd-overlay.dtbo \
				alor-interposer-vm-rcm-overlay.dtbo \
				canoe-oemvm-mtp-overlay.dtbo \
				canoe-oemvm-qrd-overlay.dtbo \
				canoe-oemvm-rcm-overlay.dtbo \
				canoe-oemvm-cdp-overlay.dtbo \
				alor-interposer-oemvm-mtp-overlay.dtbo \
				alor-interposer-oemvm-qrd-overlay.dtbo \
				alor-interposer-oemvm-rcm-overlay.dtbo

dtb-y += $(canoe_tuivm-dtb-y)

endif
endif

ifeq ($(CONFIG_ARCH_LEMANS), y)
ifeq ($(CONFIG_ARCH_QTI_VM), y)
LEMANS_LA_GVM_BASE_DTB += lemans-vm-la.dtb

LEMANS_LA_GVM_BOARDS += \
		lemans-vm-la-overlay.dtbo

LEMANS_MULTI_GVM_BASE_DTB += lemans-vm-lv-mt.dtb

LEMANS_MULTI_GVM_BOARDS += \
		lemans-vm-lv-mt-overlay.dtbo

autogvm-dtb-$(CONFIG_ARCH_QTI_VM) += \
	$(call add-overlays, $(LEMANS_LA_GVM_BOARDS),$(LEMANS_LA_GVM_BASE_DTB)) \
	$(call add-overlays, $(LEMANS_MULTI_GVM_BOARDS),$(LEMANS_MULTI_GVM_BASE_DTB))

autogvm-overlays-dtb-$(CONFIG_ARCH_QTI_VM) += \
	$(LEMANS_LA_GVM_BOARDS) $(LEMANS_LA_GVM_BASE_DTB) \
	$(LEMANS_MULTI_GVM_BOARDS) $(LEMANS_MULTI_GVM_BASE_DTB)

dtb-y += $(autogvm-dtb-y)

endif
endif

ifeq ($(CONFIG_ARCH_DIREWOLF), y)
ifeq ($(CONFIG_ARCH_QTI_VM), y)
DIREWOLF_LA_GVM_BASE_DTB += direwolf-vm-la.dtb

DIREWOLF_LA_GVM_BOARDS += \
                   direwolf-vm-la-overlay.dtbo

autogvm-dtb-$(CONFIG_ARCH_QTI_VM) += \
	$(call add-overlays, $(DIREWOLF_LA_GVM_BOARDS),$(DIREWOLF_LA_GVM_BASE_DTB))

autogvm-overlays-dtb-$(CONFIG_ARCH_QTI_VM) += \
	$(DIREWOLF_LA_GVM_BOARDS) $(DIREWOLF_LA_GVM_BASE_DTB)

dtb-y += $(autogvm-dtb-y)

endif
endif

ifeq ($(CONFIG_ARCH_NORD), y)
ifeq ($(CONFIG_ARCH_QTI_VM), y)
SA8797P_GH_LA_GVM_QAM_BASE_DTB += sa8797p-gunyah-vm-qam.dtb sa8797p-v2-gunyah-vm-qam.dtb
SA8797P_GH_LA_GVM_QAM_BOARDS += sa8797p-gunyah-vm-qam-overlay.dtbo

autogvm-dtb-$(CONFIG_ARCH_QTI_VM) += \
	$(call add-overlays, $(SA8797P_GH_LA_GVM_QAM_BOARDS),$(SA8797P_GH_LA_GVM_QAM_BASE_DTB)) \

autogvm-overlays-dtb-$(CONFIG_ARCH_QTI_VM) += \
	$(SA8797P_GH_LA_GVM_QAM_BOARDS) $(SA8797P_GH_LA_GVM_QAM_BASE_DTB) \

SA8797P_LA_GVM_BOARDS += \
		sa8797p-sdp8-vm-la-overlay.dtbo

SA8797P_LA_GVM_BASE_DTB += sa8797p-sdp8-vm-la.dtb

autogvm-dtb-$(CONFIG_ARCH_QTI_VM) += \
	$(call add-overlays, $(SA8797P_LA_GVM_BOARDS),$(SA8797P_LA_GVM_BASE_DTB)) \

autogvm-overlays-dtb-$(CONFIG_ARCH_QTI_VM) += \
	$(SA8797P_LA_GVM_BOARDS) $(SA8797P_LA_GVM_BASE_DTB) \

dtb-y += $(autogvm-dtb-y) $(autogvm-overlays-dtb-y)

endif
endif

ifeq ($(CONFIG_ARCH_MONACO_AUTO), y)
ifeq ($(CONFIG_ARCH_QTI_VM), y)
MONACO_LA_GVM_BASE_DTB += monaco-vm-la.dtb

MONACO_LA_GVM_BOARDS += \
		monaco-vm-la-overlay.dtbo

MONACO_FLEX_MULTI_GVM_BASE_DTB += \
		monaco-vm-flex-lv-mt.dtb

MONACO_FLEX_MULTI_GVM_BOARDS += \
		monaco-vm-flex-lv-mt-overlay.dtbo

MONACO_MULTI_GVM_BASE_DTB += \
		monaco-vm-lv-mt.dtb

MONACO_MULTI_GVM_BOARDS += \
		monaco-vm-lv-mt-overlay.dtbo

autogvm-dtb-$(CONFIG_ARCH_QTI_VM) += \
	$(call add-overlays, $(MONACO_LA_GVM_BOARDS),$(MONACO_LA_GVM_BASE_DTB)) \
	$(call add-overlays, $(MONACO_FLEX_MULTI_GVM_BOARDS),$(MONACO_FLEX_MULTI_GVM_BASE_DTB)) \
	$(call add-overlays, $(MONACO_MULTI_GVM_BOARDS),$(MONACO_MULTI_GVM_BASE_DTB))

autogvm-overlays-dtb-$(CONFIG_ARCH_QTI_VM) += \
	$(MONACO_LA_GVM_BOARDS) $(MONACO_LA_GVM_BASE_DTB) \
	$(MONACO_FLEX_MULTI_GVM_BOARDS) $(MONACO_FLEX_MULTI_GVM_BASE_DTB) \
	$(MONACO_MULTI_GVM_BOARDS) $(MONACO_MULTI_GVM_BASE_DTB)

dtb-y += $(autogvm-dtb-y)

endif
endif

ifeq ($(CONFIG_ARCH_ALOR), y)
ifeq ($(CONFIG_ARCH_QTI_VM), y)
canoe_tuivm-dtb-$(CONFIG_ARCH_QTI_VM) += alor-vm-atp-overlay.dtbo \
				alor-vm-mtp-overlay.dtbo \
				alor-vm-qrd-overlay.dtbo \
				alor-vm-rcm-overlay.dtbo \
				alor-vm-cdp-overlay.dtbo \
				alor-oemvm-atp-overlay.dtbo \
				alor-oemvm-mtp-overlay.dtbo \
				alor-oemvm-qrd-overlay.dtbo \
				alor-oemvm-rcm-overlay.dtbo \
				alor-oemvm-cdp-overlay.dtbo
dtb-y += $(canoe_tuivm-dtb-y)

endif
endif

ifeq ($(CONFIG_ARCH_PARROT), y)
ifeq ($(CONFIG_ARCH_QTI_VM), y)
parrot_tuivm-dtb-$(CONFIG_ARCH_QTI_VM) += parrot-vm-rumi.dtb \
			parrot-vm-atp.dtb \
			parrot-vm-idp.dtb \
			parrot-vm-idp-wcn3990.dtb \
			parrot-vm-idp-wcn3990-amoled-rcm.dtb \
			parrot-vm-idp-wcn6750-amoled.dtb \
			parrot-vm-idp-wcn6750-amoled-rcm.dtb \
			parrot-vm-qrd.dtb \
			parrot-vm-qrd-wcn6750.dtb

dtb-y += $(parrot_tuivm-dtb-y)

endif
endif

ifeq ($(CONFIG_ARCH_LEMANS), y)
ifeq ($(CONFIG_ARCH_QTI_VM), y)
LEMANS_MULTI_GVM_BASE_DTB += \
                lemans-vm-la-mt.dtb

LEMANS_MULTI_GVM_BOARDS += \
                lemans-vm-la-mt-overlay.dtbo

autogvm-dtb-$(CONFIG_ARCH_QTI_VM) += \
                $(call add-overlays, $(LEMANS_MULTI_GVM_BOARDS),$(LEMANS_MULTI_GVM_BASE_DTB))

autogvm-overlays-dtb-$(CONFIG_ARCH_QTI_VM) += \
                $(LEMANS_MULTI_GVM_BOARDS) $(LEMANS_MULTI_GVM_BASE_DTB)

dtb-y += $(autogvm-dtb-y)

endif
endif

ifeq ($(CONFIG_ARCH_MONACO_AUTO), y)
ifeq ($(CONFIG_ARCH_QTI_VM), y)
LEMANS_MULTI_GVM_BASE_DTB += \
                monaco-vm-la-mt.dtb

LEMANS_MULTI_GVM_BOARDS += \
                monaco-vm-la-mt-overlay.dtbo

autogvm-dtb-$(CONFIG_ARCH_QTI_VM) += \
                $(call add-overlays, $(MONACO_MULTI_GVM_BOARDS),$(MONACO_MULTI_GVM_BASE_DTB))

autogvm-overlays-dtb-$(CONFIG_ARCH_QTI_VM) += \
                $(MONACO_MULTI_GVM_BOARDS) $(MONACO_MULTI_GVM_BASE_DTB)

dtb-y += $(autogvm-dtb-y)

endif
endif


always-y        := $(dtb-y)
subdir-y        := $(dts-dirs)
clean-files     := *.dtb *.dtbo
