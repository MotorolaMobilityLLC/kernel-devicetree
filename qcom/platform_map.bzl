load("@bazel_skylib//lib:sets.bzl", "sets")

_platform_map = {
    "art": {
        "dtb_list": [
            # keep sorted
            {"name": "art.dtb"},
            {
                "name": "artp.dtb",
                "apq": True,
            },
            {
                "name": "artp-v2.dtb",
                "apq": True,
            },
            {"name": "art-v2.dtb"},
        ],
        "dtbo_list": [
            # keep sorted
            {"name": "art-atp-overlay.dtbo"},
            {"name": "art-atp-firewheel-overlay.dtbo"},
            {"name": "art-cdp-overlay.dtbo"},
            {"name": "art-cdp-peach-overlay.dtbo"},
            {"name": "art-cdp-firewheel-overlay.dtbo"},
            {"name": "art-mtp-fig-bt-st54l-overlay.dtbo"},
            {"name": "art-mtp-fig-pro-overlay.dtbo"},
            {"name": "art-mtp-fig-qmp1000-3.5mm-overlay.dtbo"},
            {"name": "art-mtp-fig-qmp1000-overlay.dtbo"},
            {"name": "art-mtp-fig-st54l-overlay.dtbo"},
            {"name": "art-mtp-peach-st54l-overlay.dtbo"},
            {"name": "art-omtp-overlay.dtbo"},
            {"name": "art-qrd-fig-harmonium-overlay.dtbo"},
            {"name": "art-qrd-fig-harmonium-165hz-overlay.dtbo"},
            {"name": "art-qrd-fig-harmonium-185hz-overlay.dtbo"},
            {"name": "art-qrd-fig-qmp1000-overlay.dtbo"},
            {"name": "art-qrd-fig-qmp1000-firewheel-overlay.dtbo"},
            {"name": "art-rcm-fig-overlay.dtbo"},
            {"name": "art-rcm-fig-firewheel-overlay.dtbo"},
            {"name": "art-rcm-peach-sn300u-overlay.dtbo"},
            {"name": "art-rumi-overlay.dtbo"},
            {"name": "art-atp-lp6-overlay.dtbo"},
            {"name": "art-cdp-lp6-overlay.dtbo"},
            {"name": "art-mtp-fig-bt-st54l-lp6-overlay.dtbo"},
            {"name": "art-mtp-fig-pro-lp6-overlay.dtbo"},
            {"name": "art-mtp-fig-qmp1000-3.5mm-lp6-overlay.dtbo"},
            {"name": "art-mtp-fig-qmp1000-lp6-overlay.dtbo"},
            {"name": "art-mtp-fig-st54l-lp6-overlay.dtbo"},
            {"name": "art-mtp-peach-st54l-lp6-overlay.dtbo"},
            {"name": "art-omtp-lp6-overlay.dtbo"},
            {"name": "art-qrd-fig-harmonium-lp6-overlay.dtbo"},
            {"name": "art-qrd-fig-qmp1000-lp6-overlay.dtbo"},
            {"name": "art-rcm-fig-lp6-overlay.dtbo"},
            {"name": "art-rcm-peach-sn300u-lp6-overlay.dtbo"},
            {"name": "artp-hdk-fig-qmp1000-overlay.dtbo"},
        ],
        "binary_compatible_with": ["pebble", "artl", "arth", "coast"],
    },
    "artl": {
        "dtb_list": [
            # keep sorted
            {"name": "artl.dtb"},
        ],
        "dtbo_list": [
            # keep sorted
            {"name": "artl-qrd-fig-qmp1000-overlay.dtbo"},
            {"name": "artl-qrd-fig-harmonium-overlay.dtbo"},
            {"name": "artl-mtp-fig-st54l-overlay.dtbo"},
            {"name": "artl-mtp-fig-bt-st54l-overlay.dtbo"},
            {"name": "artl-mtp-fig-qmp1000-3.5mm-overlay.dtbo"},
            {"name": "artl-mtp-fig-pro-overlay.dtbo"},
            {"name": "artl-mtp-peach-st54l-overlay.dtbo"},
            {"name": "artl-mtp-peach-qmp1000-overlay.dtbo"},
            {"name": "artl-rcm-fig-overlay.dtbo"},
            {"name": "artl-rcm-peach-sn300u-overlay.dtbo"},
        ],
    },
    "arth": {
        "dtb_list": [
            # keep sorted
            {"name": "arth.dtb"},
        ],
        "dtbo_list": [
            # keep sorted
            {"name": "arth-mtp-overlay.dtbo"},
            {"name": "arth-cdp-overlay.dtbo"},
            {"name": "arth-qrd-heap-overlay.dtbo"},
        ],
    },
    "pebble": {
        "dtb_list": [
            # keep sorted
            {"name": "pebble.dtb"},
            {
                "name": "pebblep.dtb",
                "apq": True,
            },
            {"name": "pebble-v1_1.dtb"},
            {
                "name": "pebblep-v1_1.dtb",
                "apq": True,
            },
        ],
        "dtbo_list": [
            # keep sorted
            {"name": "pebble-atp-overlay.dtbo"},
            {"name": "pebble-atp-ufs5-overlay.dtbo"},
            {"name": "pebble-cdp-fig-pandeiro-overlay.dtbo"},
            {"name": "pebble-cdp-fig-pandeiro-ufs5-overlay.dtbo"},
            {"name": "pebble-cdp-overlay.dtbo"},
            {"name": "pebble-cdp-ufs5-overlay.dtbo"},
            {"name": "pebble-cdp-wcn7750-overlay.dtbo"},
            {"name": "pebble-cdp-fig-firewheel-overlay.dtbo"},
            {"name": "pebble-hdk-overlay.dtbo"},
            {"name": "pebble-mtp-fig-overlay.dtbo"},
            {"name": "pebble-mtp-harmonium-overlay.dtbo"},
            {"name": "pebble-mtp-overlay.dtbo"},
            {"name": "pebble-mtp-rf-pandeiro-overlay.dtbo"},
            {"name": "pebble-mtp-rf-pandeiro-st33j-overlay.dtbo"},
            {"name": "pebble-mtp-rf-pandeiro-st33j-ufs5-overlay.dtbo"},
            {"name": "pebble-mtp-rf-pandeiro-ufs5-overlay.dtbo"},
            {"name": "pebble-mtp-rf-wcd9395-qmp1000-overlay.dtbo"},
            {"name": "pebble-mtp-rf-pandeiro-peach-overlay.dtbo"},
            {"name": "pebble-mtp-rf-pandeiro-wcn785x-overlay.dtbo"},
            {"name": "pebble-qrd-no-st33j-overlay.dtbo"},
            {"name": "pebble-qrd-overlay.dtbo"},
            {"name": "pebble-qrd-ufs5-overlay.dtbo"},
            {"name": "pebble-qrd-wcn7750-overlay.dtbo"},
            {"name": "pebble-rcm-overlay.dtbo"},
            {"name": "pebble-rcm-ufs5-overlay.dtbo"},
            {"name": "pebble-rcm-ufs5-wcn7750-overlay.dtbo"},
            {"name": "pebble-rcm-wcn7750-overlay.dtbo"},
            {"name": "pebble-rumi-overlay.dtbo"},
            {"name": "pebble-mtp-peach-estoril-overlay.dtbo"},
            {"name": "pebble-mtp-peach-overlay.dtbo"},
            {"name": "pebble-mtp-wcn785x-estoril-overlay.dtbo"},
            {"name": "pebble-mtp-wcn785x-overlay.dtbo"},
            {"name": "pebble-rcm-peach-pandeiro-overlay.dtbo"},
            {"name": "pebble-rcm-wcn785x-pandeiro-overlay.dtbo"},
        ],
    },
    "pebble-le": {
        "dtb_list": [
            # keep sorted
            {"name": "pebble.dtb"},
            {
                "name": "pebblep.dtb",
                "apq": True,
            },
        ],
        "dtbo_list": [
            # keep sorted
            {"name": "pebble-atp-overlay.dtbo"},
            {"name": "pebble-atp-ufs5-overlay.dtbo"},
            {"name": "pebble-cdp-fig-pandeiro-overlay.dtbo"},
            {"name": "pebble-cdp-fig-pandeiro-ufs5-overlay.dtbo"},
            {"name": "pebble-cdp-overlay.dtbo"},
            {"name": "pebble-cdp-ufs5-overlay.dtbo"},
            {"name": "pebble-cdp-wcn7750-overlay.dtbo"},
            {"name": "pebble-hdk-overlay.dtbo"},
            {"name": "pebble-mtp-fig-overlay.dtbo"},
            {"name": "pebble-mtp-overlay.dtbo"},
            {"name": "pebble-mtp-rf-pandeiro-overlay.dtbo"},
            {"name": "pebble-mtp-rf-pandeiro-st33j-overlay.dtbo"},
            {"name": "pebble-mtp-rf-pandeiro-st33j-ufs5-overlay.dtbo"},
            {"name": "pebble-mtp-rf-pandeiro-ufs5-overlay.dtbo"},
            {"name": "pebble-mtp-rf-wcd9395-qmp1000-overlay.dtbo"},
            {"name": "pebble-qrd-overlay.dtbo"},
            {"name": "pebble-qrd-ufs5-overlay.dtbo"},
            {"name": "pebble-qrd-wcn7750-overlay.dtbo"},
            {"name": "pebble-rcm-overlay.dtbo"},
            {"name": "pebble-rcm-ufs5-overlay.dtbo"},
            {"name": "pebble-rcm-ufs5-wcn7750-overlay.dtbo"},
            {"name": "pebble-rcm-wcn7750-overlay.dtbo"},
            {"name": "pebble-rumi-overlay.dtbo"},
        ],
    },
    "art-tuivm": {
        "dtb_list": [
            # keep sorted
            {"name": "art-oemvm-base.dtb"},
            {"name": "art-vm-base.dtb"},
        ],
        "dtbo_list": [
            # keep sorted
            {"name": "art-vm-cdp-overlay.dtbo"},
            {"name": "art-vm-mtp-overlay.dtbo"},
            {"name": "art-vm-omtp-overlay.dtbo"},
            {"name": "art-vm-qrd-overlay.dtbo"},
            {"name": "art-vm-rcm-overlay.dtbo"},
            {"name": "art-vm-rumi-overlay.dtbo"},
        ],
        "binary_compatible_with": ["arth-tuivm", "pebble-tuivm", "coast-tuivm"],
    },
    "art-oemvm": {
        "dtb_list": [
            # keep sorted
            {"name": "art-oemvm-base.dtb"},
            {"name": "art-vm-base.dtb"},
        ],
        "dtbo_list": [
            # keep sorted
            {"name": "art-oemvm-cdp-overlay.dtbo"},
            {"name": "art-oemvm-mtp-overlay.dtbo"},
            {"name": "art-oemvm-omtp-overlay.dtbo"},
            {"name": "art-oemvm-qrd-overlay.dtbo"},
            {"name": "art-oemvm-rcm-overlay.dtbo"},
            {"name": "art-oemvm-rumi-overlay.dtbo"},
        ],
        "binary_compatible_with": ["arth-oemvm", "pebble-oemvm", "coast-oemvm"],
    },
    "art-vms": {
        "dtb_list": [
            {"name": "art-oemvm-base.dtb"},
            {"name": "art-vm-base.dtb"},
        ],
        "dtbo_list": [
            {"name": "art-oemvm-cdp-overlay.dtbo", "id": "0x00000031"},
            {"name": "art-oemvm-mtp-overlay.dtbo", "id": "0x00000031"},
            {"name": "art-oemvm-omtp-overlay.dtbo", "id": "0x00000031"},
            {"name": "art-oemvm-qrd-overlay.dtbo", "id": "0x00000031"},
            {"name": "art-oemvm-rcm-overlay.dtbo", "id": "0x00000031"},
            {"name": "art-oemvm-rumi-overlay.dtbo", "id": "0x00000031"},
            {"name": "art-vm-cdp-overlay.dtbo", "id": "0x0000002D"},
            {"name": "art-vm-mtp-overlay.dtbo", "id": "0x0000002D"},
            {"name": "art-vm-omtp-overlay.dtbo", "id": "0x0000002D"},
            {"name": "art-vm-qrd-overlay.dtbo", "id": "0x0000002D"},
            {"name": "art-vm-rcm-overlay.dtbo", "id": "0x0000002D"},
            {"name": "art-vm-rumi-overlay.dtbo", "id": "0x0000002D"},
            {"name": "arth-oemvm-mtp-overlay.dtbo", "id": "0x00000031"},
            {"name": "arth-vm-mtp-overlay.dtbo", "id": "0x0000002D"},
            {"name": "coast-oemvm-atp-overlay.dtbo", "id": "0x00000031"},
            {"name": "coast-oemvm-cdp-overlay.dtbo", "id": "0x00000031"},
            {"name": "coast-oemvm-mtp-overlay.dtbo", "id": "0x00000031"},
            {"name": "coast-oemvm-qrd-overlay.dtbo", "id": "0x00000031"},
            {"name": "coast-oemvm-rcm-overlay.dtbo", "id": "0x00000031"},
            {"name": "coast-vm-atp-overlay.dtbo", "id": "0x0000002D"},
            {"name": "coast-vm-cdp-overlay.dtbo", "id": "0x0000002D"},
            {"name": "coast-vm-mtp-overlay.dtbo", "id": "0x0000002D"},
            {"name": "coast-vm-qrd-overlay.dtbo", "id": "0x0000002D"},
            {"name": "coast-vm-rcm-overlay.dtbo", "id": "0x0000002D"},
            {"name": "pebble-oemvm-atp-overlay.dtbo", "id": "0x00000031"},
            {"name": "pebble-oemvm-cdp-overlay.dtbo", "id": "0x00000031"},
            {"name": "pebble-oemvm-mtp-overlay.dtbo", "id": "0x00000031"},
            {"name": "pebble-oemvm-qrd-overlay.dtbo", "id": "0x00000031"},
            {"name": "pebble-oemvm-rcm-overlay.dtbo", "id": "0x00000031"},
            {"name": "pebble-vm-atp-overlay.dtbo", "id": "0x0000002D"},
            {"name": "pebble-vm-cdp-overlay.dtbo", "id": "0x0000002D"},
            {"name": "pebble-vm-mtp-overlay.dtbo", "id": "0x0000002D"},
            {"name": "pebble-vm-qrd-overlay.dtbo", "id": "0x0000002D"},
            {"name": "pebble-vm-rcm-overlay.dtbo", "id": "0x0000002D"},
        ],
    },
    "arth-tuivm": {
        "dtbo_list": [
            # keep sorted
            {"name": "arth-vm-mtp-overlay.dtbo"},
        ],
    },
    "arth-oemvm": {
        "dtbo_list": [
            # keep sorted
            {"name": "arth-oemvm-mtp-overlay.dtbo"},
        ],
    },
    "pebble-tuivm": {
        "dtbo_list": [
            # keep sorted
            {"name": "pebble-vm-atp-overlay.dtbo"},
            {"name": "pebble-vm-cdp-overlay.dtbo"},
            {"name": "pebble-vm-mtp-overlay.dtbo"},
            {"name": "pebble-vm-qrd-overlay.dtbo"},
            {"name": "pebble-vm-rcm-overlay.dtbo"},
        ],
    },
    "pebble-oemvm": {
        "dtbo_list": [
            # keep sorted
            {"name": "pebble-oemvm-atp-overlay.dtbo"},
            {"name": "pebble-oemvm-cdp-overlay.dtbo"},
            {"name": "pebble-oemvm-mtp-overlay.dtbo"},
            {"name": "pebble-oemvm-qrd-overlay.dtbo"},
            {"name": "pebble-oemvm-rcm-overlay.dtbo"},
        ],
    },
    "coast": {
        "dtb_list": [
            # keep sorted
            {"name": "coast.dtb"},
            {
                "name": "coastp.dtb",
                "apq": True,
            },
        ],
        "dtbo_list": [
            # keep sorted
            {"name": "coast-atp-overlay.dtbo"},
            {"name": "coast-cdp-overlay.dtbo"},
            {"name": "coast-mtp-overlay.dtbo"},
            {"name": "coast-mtp-st33j-overlay.dtbo"},
            {"name": "coast-mtp-wcd9395dmic-overlay.dtbo"},
            {"name": "coast-mtp-wcd9395dmic-st33j-overlay.dtbo"},
            {"name": "coast-mtp-lp5-ufs3-overlay.dtbo"},
            {"name": "coast-mtp-lp5-ufs3-st33j-overlay.dtbo"},
            {"name": "coast-qrd-overlay.dtbo"},
            {"name": "coast-qrd-qca6750-overlay.dtbo"},
            {"name": "coast-rcm-lp4-overlay.dtbo"},
            {"name": "coast-rcm-lp4-qca6750-overlay.dtbo"},
            {"name": "coast-rcm-lp5-qca6750-overlay.dtbo"},
            {"name": "coast-rcm-overlay.dtbo"},
            {"name": "coast-rumi-overlay.dtbo"},
        ],
    },
    "coast-tuivm": {
        "dtbo_list": [
            # keep sorted
            {"name": "coast-oemvm-atp-overlay.dtbo"},
            {"name": "coast-oemvm-cdp-overlay.dtbo"},
            {"name": "coast-oemvm-mtp-overlay.dtbo"},
            {"name": "coast-oemvm-qrd-overlay.dtbo"},
            {"name": "coast-oemvm-rcm-overlay.dtbo"},
            {"name": "coast-vm-atp-overlay.dtbo"},
            {"name": "coast-vm-cdp-overlay.dtbo"},
            {"name": "coast-vm-mtp-overlay.dtbo"},
            {"name": "coast-vm-qrd-overlay.dtbo"},
            {"name": "coast-vm-rcm-overlay.dtbo"},
        ],
    },
    "coast-oemvm": {
        "dtbo_list": [
            # keep sorted
            {"name": "coast-oemvm-atp-overlay.dtbo"},
            {"name": "coast-oemvm-cdp-overlay.dtbo"},
            {"name": "coast-oemvm-mtp-overlay.dtbo"},
            {"name": "coast-oemvm-qrd-overlay.dtbo"},
            {"name": "coast-oemvm-rcm-overlay.dtbo"},
        ],
    },
    "autogvm": {
        "dtb_list": [
            # keep sorted
            {"name": "lemans-vm-la.dtb"},
            {"name": "lemans-vm-lv-mt.dtb"},
            {"name": "sa8797p-gunyah-vm-qam.dtb"},
            {"name": "sa8797p-v2-gunyah-vm-qam.dtb"},
            {"name": "monaco-vm-la.dtb"},
            {"name": "monaco-vm-lv-mt.dtb"},
            {"name": "monaco-vm-flex-lv-mt.dtb"},
            {"name": "sa8797p-sdp8-vm-la.dtb"},
            {"name": "lemans-vm-la-mt.dtb"},
            {"name": "monaco-vm-la-mt.dtb"},
        ],
        "dtbo_list": [
            # keep sorted
            {"name": "lemans-vm-la-overlay.dtbo"},
            {"name": "lemans-vm-lv-mt-overlay.dtbo"},
            {"name": "sa8797p-gunyah-vm-qam-overlay.dtbo"},
            {"name": "monaco-vm-la-overlay.dtbo"},
            {"name": "monaco-vm-lv-mt-overlay.dtbo"},
            {"name": "monaco-vm-flex-lv-mt-overlay.dtbo"},
            {"name": "sa8797p-sdp8-vm-la-overlay.dtbo"},
            {"name": "lemans-vm-la-mt-overlay.dtbo"},
            {"name": "monaco-vm-la-mt-overlay.dtbo"},
        ],
    },
    "canoe": {
        "dtb_list": [
            # keep sorted
            {"name": "canoe.dtb"},
            {
                "name": "canoep.dtb",
                "apq": True,
            },
            {
                "name": "canoep-tp.dtb",
                "apq": True,
            },
            {
                "name": "canoep-tp-v2.dtb",
                "apq": True,
            },
            {
                "name": "canoep-v2.dtb",
                "apq": True,
            },
            {"name": "canoe-tp.dtb"},
            {"name": "canoe-tp-v2.dtb"},
            {"name": "canoe-v2.dtb"},
            {"name": "whale.dtb"},
            {
                "name": "whalep.dtb",
                "apq": True,
            },
            {
                "name": "canoep-sg.dtb",
                "apq": True,
            },
            {
                "name": "canoep-sg-v2.dtb",
                "apq": True,
            },
        ],
        "dtbo_list": [
            # keep sorted
            {"name": "canoe-atp-overlay.dtbo"},
            {"name": "canoe-cdp-kiwi-no-l3k-overlay.dtbo"},
            {"name": "canoe-cdp-kiwi-overlay.dtbo"},
            {"name": "canoe-cdp-overlay.dtbo"},
            {"name": "canoe-cdp-st54l-pandeiro-i2s-overlay.dtbo"},
            {"name": "canoe-cdp-st54l-pandeiro-no-l3k-overlay.dtbo"},
            {"name": "canoe-cdp-st54l-pandeiro-overlay.dtbo"},
            {"name": "canoe-mtp-3.5mm-overlay.dtbo"},
            {"name": "canoe-mtp-kiwi-overlay.dtbo"},
            {"name": "canoe-mtp-mango-overlay.dtbo"},
            {"name": "canoe-mtp-overlay.dtbo"},
            {"name": "canoe-mtp-pdm-mic-overlay.dtbo"},
            {"name": "canoe-mtp-pictor-overlay.dtbo"},
            {"name": "canoe-mtp-qmp1000-overlay.dtbo"},
            {"name": "canoe-mtp-st54l-pandeiro-overlay.dtbo"},
            {"name": "canoe-qrd-st54l-kundu-overlay.dtbo"},
            {"name": "canoe-qrd-st54l-pandeiro-overlay.dtbo"},
            {"name": "canoe-rcm-kiwi-overlay.dtbo"},
            {"name": "canoe-rcm-overlay.dtbo"},
            {"name": "canoe-rcm-st54l-pandeiro-overlay.dtbo"},
            {"name": "canoep-hdk-overlay.dtbo"},
            {"name": "canoe-rumi-overlay.dtbo"},
        ],
        "binary_compatible_with": ["alor", "alor-interposer"],
    },
    "canoe-le": {
        "dtb_list": [
            # keep sorted
            {"name": "canoe.dtb"},
            {
                "name": "canoep.dtb",
                "apq": True,
            },
            {
                "name": "canoep-tp.dtb",
                "apq": True,
            },
            {
                "name": "canoep-tp-v2.dtb",
                "apq": True,
            },
            {
                "name": "canoep-v2.dtb",
                "apq": True,
            },
            {"name": "canoe-tp.dtb"},
            {"name": "canoe-tp-v2.dtb"},
            {"name": "canoe-v2.dtb"},
            {"name": "whale.dtb"},
            {
                "name": "whalep.dtb",
                "apq": True,
            },
        ],
        "dtbo_list": [
            # keep sorted
            {"name": "canoe-atp-overlay.dtbo"},
            {"name": "canoe-cdp-kiwi-overlay.dtbo"},
            {"name": "canoe-cdp-overlay.dtbo"},
            {"name": "canoe-cdp-st54l-pandeiro-i2s-overlay.dtbo"},
            {"name": "canoe-cdp-st54l-pandeiro-overlay.dtbo"},
            {"name": "canoe-mtp-3.5mm-overlay.dtbo"},
            {"name": "canoe-mtp-kiwi-overlay.dtbo"},
            {"name": "canoe-mtp-mango-overlay.dtbo"},
            {"name": "canoe-mtp-overlay.dtbo"},
            {"name": "canoe-mtp-pdm-mic-overlay.dtbo"},
            {"name": "canoe-mtp-pictor-overlay.dtbo"},
            {"name": "canoe-mtp-qmp1000-overlay.dtbo"},
            {"name": "canoe-mtp-st54l-pandeiro-overlay.dtbo"},
            {"name": "canoe-qrd-st54l-kundu-overlay.dtbo"},
            {"name": "canoe-qrd-st54l-pandeiro-overlay.dtbo"},
            {"name": "canoe-rcm-kiwi-overlay.dtbo"},
            {"name": "canoe-rcm-overlay.dtbo"},
            {"name": "canoe-rcm-st54l-pandeiro-overlay.dtbo"},
            {"name": "canoep-hdk-overlay.dtbo"},
            {"name": "canoe-rumi-overlay.dtbo"},
        ],
        "binary_compatible_with": ["alor", "alor-interposer"],
    },
    "alor": {
        "dtb_list": [
            # keep sorted
            {"name": "alor.dtb"},
            {
                "name": "alorp.dtb",
                "apq": True,
            },
        ],
        "dtbo_list": [
            # keep sorted
            {"name": "alor-atp-overlay.dtbo"},
            {"name": "alor-cdp-overlay.dtbo"},
            {"name": "alor-cdp-peach-overlay.dtbo"},
            {"name": "alor-mtp-overlay.dtbo"},
            {"name": "alor-mtp-pm7550ba-smb1398-overlay.dtbo"},
            {"name": "alor-mtp-pmih010x-smb1398-overlay.dtbo"},
            {"name": "alor-rcm-overlay.dtbo"},
            {"name": "alor-rcm-peach-overlay.dtbo"},
            {"name": "alor-qrd-overlay.dtbo"},
            {"name": "alor-qrd-peach-overlay.dtbo"},
            {"name": "alor-qrd-ufcs-overlay.dtbo"},
            {"name": "alor-rumi-overlay.dtbo"},
        ],
    },
    "alor-interposer": {
        "dtb_list": [
            # keep sorted
            {"name": "alor-interposer.dtb"},
            {"name": "alor-interposer-v2.dtb"},
        ],
        "dtbo_list": [
            # keep sorted
            {"name": "alor-interposer-mtp-overlay.dtbo"},
            {"name": "alor-interposer-rcm-overlay.dtbo"},
            {"name": "alor-interposer-qrd-st54l-pandeiro-overlay.dtbo"},
        ],
    },
    "malabar": {
        "dtb_list": [
            {"name": "malabar.dtb"},
        ],
        "dtbo_list": [
            {
                "name": "malabar-rumi-overlay.dtbo",
                "apq": False,
            },
        ],
    },
    "bengal": {
        "dtb_list": [
            # keep sorted
            {"name": "khaje.dtb"},
            {"name": "khajep.dtb"},
            {"name": "khajeq.dtb"},
            {"name": "khajeg.dtb"},
            {"name": "khaje-3gb.dtb"},
        ],
        "dtbo_list": [
            # keep sorted
            {"name": "khaje-idp-overlay.dtbo"},
            {"name": "khaje-qrd-overlay.dtbo"},
            {"name": "khaje-qrd-nowcd9375-overlay.dtbo"},
            {"name": "khaje-idp-nopmi-overlay.dtbo"},
            {"name": "khaje-qrd-nopmi-overlay.dtbo"},
            {"name": "khaje-idps-display-90hz-overlay.dtbo"},
            {"name": "khaje-atp-overlay.dtbo"},
            {"name": "khaje-idp-usbc-overlay.dtbo"},
            {"name": "khaje-idp-pm8010-overlay.dtbo"},
            {"name": "khajep-atp-overlay.dtbo"},
            {"name": "khajep-qrd-overlay.dtbo"},
            {"name": "khajep-qrd-hvdcp3p5-overlay.dtbo"},
            {"name": "khajep-qrd-nowcd9375-overlay.dtbo"},
            {"name": "khajep-qrd-nopmi-overlay.dtbo"},
            {"name": "khajep-idp-overlay.dtbo"},
            {"name": "khajep-idp-nopmi-overlay.dtbo"},
            {"name": "khajep-idp-usbc-overlay.dtbo"},
            {"name": "khajep-idp-pm8010-overlay.dtbo"},
            {"name": "khajep-idps-display-90hz-overlay.dtbo"},
            {"name": "khajeq-atp-overlay.dtbo"},
            {"name": "khajeq-qrd-overlay.dtbo"},
            {"name": "khajeq-qrd-hvdcp3p5-overlay.dtbo"},
            {"name": "khajeq-qrd-nowcd9375-overlay.dtbo"},
            {"name": "khajeq-qrd-nopmi-overlay.dtbo"},
            {"name": "khajeq-idp-overlay.dtbo"},
            {"name": "khajeq-idp-nopmi-overlay.dtbo"},
            {"name": "khajeq-idp-usbc-overlay.dtbo"},
            {"name": "khajeq-idp-pm8010-overlay.dtbo"},
            {"name": "khajeq-idps-display-90hz-overlay.dtbo"},
            {"name": "khajeg-atp-overlay.dtbo"},
            {"name": "khajeg-qrd-overlay.dtbo"},
            {"name": "khajeg-qrd-hvdcp3p5-overlay.dtbo"},
            {"name": "khajeg-qrd-nowcd9375-overlay.dtbo"},
            {"name": "khajeg-qrd-nopmi-overlay.dtbo"},
            {"name": "khajeg-idp-overlay.dtbo"},
            {"name": "khajeg-idp-nopmi-overlay.dtbo"},
            {"name": "khajeg-idp-usbc-overlay.dtbo"},
            {"name": "khajeg-idp-pm8010-overlay.dtbo"},
            {"name": "khajeg-idps-display-90hz-overlay.dtbo"},
        ],
    },
    "monaco": {
        "dtb_list": [
            {"name": "monaco.dtb"},
            {"name": "monacop.dtb"},
        ],
        "dtbo_list": [
            # keep sorted
            {"name": "monaco-idp-v1-overlay.dtbo"},
            {"name": "monaco-idp-v1.1-overlay.dtbo"},
            {"name": "monaco-standalone-idp-v1-overlay.dtbo"},
            {"name": "monaco-idp-v2-overlay.dtbo"},
            {"name": "monaco-standalone-idp-v2-overlay.dtbo"},
            {"name": "monaco-idp-v3-overlay.dtbo"},
            {"name": "monaco-standalone-idp-v3-overlay.dtbo"},
            {"name": "monaco-wdp-v1-overlay.dtbo"},
            {"name": "monaco-wdp-v1.1-overlay.dtbo"},
            {"name": "monaco-standalone-wdp-v1-overlay.dtbo"},
            {"name": "monaco-atp-v1-overlay.dtbo"},
            {"name": "monaco-standalone-atp-v1-overlay.dtbo"},
        ],
    },
    "lahaina": {
        "dtb_list": [
            {"name": "yupik-iot.dtb"},
            {"name": "katmai.dtb"},
            {"name": "katmai-fp2.dtb"},
            {"name": "katmai-fp3.dtb"},
            {"name": "katmai-fp2p5.dtb"},
            {
                "name": "yupikp-iot.dtb",
                "apq": True,
            },
            {
                "name": "katmaip.dtb",
                "apq": True,
            },
            {
                "name": "katmaip-fp2.dtb",
                "apq": True,
            },
            {
                "name": "katmaip-fp3.dtb",
                "apq": True,
            },
            {
                "name": "katmaip-fp2p5.dtb",
                "apq": True,
            },
        ],
        "dtbo_list": [
            # keep sorted
            {"name": "yupik-iot-idp-overlay.dtbo"},
            {"name": "yupik-iot-idp-pm7250b-overlay.dtbo"},
            {"name": "yupik-iot-qrd-overlay.dtbo"},
            {"name": "yupik-iot-hsp-overlay.dtbo"},
            {"name": "yupik-iot-hsp-pm7250b-overlay.dtbo"},
            {"name": "yupik-iot-idps-amoled-overlay.dtbo"},
            {"name": "katmai-hsp-overlay.dtbo"},
            {"name": "katmai-hsp-pm7250b-overlay.dtbo"},
            {"name": "katmai-fp2-hsp-overlay.dtbo"},
            {"name": "katmai-fp2-hsp-pm7250b-overlay.dtbo"},
            {"name": "katmai-fp2p5-hsp-overlay.dtbo"},
            {"name": "katmai-fp2p5-hsp-pm7250b-overlay.dtbo"},
            {"name": "katmai-fp3-hsp-overlay.dtbo"},
            {"name": "katmai-fp3-hsp-pm7250b-overlay.dtbo"},
            {"name": "yupikp-iot-idp-overlay.dtbo"},
            {"name": "yupikp-iot-idp-pm7250b-overlay.dtbo"},
            {"name": "yupikp-iot-qrd-overlay.dtbo"},
            {"name": "yupikp-iot-hsp-overlay.dtbo"},
            {"name": "yupikp-iot-hsp-pm7250b-overlay.dtbo"},
            {"name": "yupikp-iot-idps-amoled-overlay.dtbo"},
            {"name": "katmaip-hsp-overlay.dtbo"},
            {"name": "katmaip-hsp-pm7250b-overlay.dtbo"},
            {"name": "katmaip-fp2-hsp-overlay.dtbo"},
            {"name": "katmaip-fp2-hsp-pm7250b-overlay.dtbo"},
            {"name": "katmaip-fp2p5-hsp-overlay.dtbo"},
            {"name": "katmaip-fp2p5-hsp-pm7250b-overlay.dtbo"},
            {"name": "katmaip-fp3-hsp-overlay.dtbo"},
            {"name": "katmaip-fp3-hsp-pm7250b-overlay.dtbo"},
        ],
    },
    "hamoa": {
        "dtb_list": [
            {"name": "x1e80100.dtb"},
        ],
        "dtbo_list": [
            {"name": "x1e80100-crd-overlay.dtbo"},
        ],
        "binary_compatible_with": ["x1p42100"],
    },
    "x1p42100": {
        "dtb_list": [
            {"name": "x1p42100.dtb"},
        ],
        "dtbo_list": [
            {"name": "x1p42100-crd-overlay.dtbo"},
        ],
    },
    "canoe-tuivm": {
        "dtb_list": [
            # keep sorted
            {"name": "alor-interposer-vm-mtp.dtb"},
            {"name": "alor-interposer-vm-qrd.dtb"},
            {"name": "alor-interposer-vm-rcm.dtb"},
            {"name": "canoe-vm-base.dtb"},
            {"name": "canoe-vm-cdp.dtb"},
            {"name": "canoe-vm-mtp.dtb"},
            {"name": "canoe-vm-qrd.dtb"},
            {"name": "canoe-vm-rcm.dtb"},
            {"name": "canoep-vm-hdk.dtb"},
            {"name": "canoe-vm-rumi.dtb"},
        ],
        "dtbo_list": [
            # keep sorted
            {"name": "canoe-vm-mtp-overlay.dtbo"},
            {"name": "canoe-vm-qrd-overlay.dtbo"},
            {"name": "canoe-vm-rcm-overlay.dtbo"},
            {"name": "canoe-vm-cdp-overlay.dtbo"},
            {"name": "alor-interposer-vm-mtp-overlay.dtbo"},
            {"name": "alor-interposer-vm-qrd-overlay.dtbo"},
            {"name": "alor-interposer-vm-rcm-overlay.dtbo"},
        ],
        "binary_compatible_with": ["alor-vm"],
    },
    "canoe-oemvm": {
        "dtb_list": [
            # keep sorted
            {"name": "alor-interposer-oemvm-mtp.dtb"},
            {"name": "alor-interposer-oemvm-qrd.dtb"},
            {"name": "alor-interposer-oemvm-rcm.dtb"},
            {"name": "canoe-oemvm-base.dtb"},
            {"name": "canoe-oemvm-cdp.dtb"},
            {"name": "canoe-oemvm-mtp.dtb"},
            {"name": "canoe-oemvm-qrd.dtb"},
            {"name": "canoe-oemvm-rcm.dtb"},
            {"name": "canoe-oemvm-rumi.dtb"},
            {"name": "canoep-oemvm-hdk.dtb"},
        ],
        "dtbo_list": [
            # keep sorted
            {"name": "canoe-oemvm-mtp-overlay.dtbo"},
            {"name": "canoe-oemvm-qrd-overlay.dtbo"},
            {"name": "canoe-oemvm-rcm-overlay.dtbo"},
            {"name": "canoe-oemvm-cdp-overlay.dtbo"},
            {"name": "alor-interposer-oemvm-mtp-overlay.dtbo"},
            {"name": "alor-interposer-oemvm-qrd-overlay.dtbo"},
            {"name": "alor-interposer-oemvm-rcm-overlay.dtbo"},
        ],
        "binary_compatible_with": ["alor-oemvm"],
    },
    "canoe-vms": {
        "dtb_list": [
            {"name": "canoe-oemvm-base.dtb"},
            {"name": "canoe-vm-base.dtb"},
        ],
        "dtbo_list": [
            {"name": "canoe-oemvm-cdp-overlay.dtbo", "id": "0x00000031"},
            {"name": "canoe-oemvm-mtp-overlay.dtbo", "id": "0x00000031"},
            {"name": "canoe-oemvm-qrd-overlay.dtbo", "id": "0x00000031"},
            {"name": "canoe-oemvm-rcm-overlay.dtbo", "id": "0x00000031"},
            {"name": "alor-interposer-oemvm-mtp-overlay.dtbo", "id": "0x00000031"},
            {"name": "alor-interposer-oemvm-qrd-overlay.dtbo", "id": "0x00000031"},
            {"name": "alor-interposer-oemvm-rcm-overlay.dtbo", "id": "0x00000031"},
            {"name": "canoe-vm-mtp-overlay.dtbo", "id": "0x0000002D"},
            {"name": "canoe-vm-qrd-overlay.dtbo", "id": "0x0000002D"},
            {"name": "canoe-vm-rcm-overlay.dtbo", "id": "0x0000002D"},
            {"name": "canoe-vm-cdp-overlay.dtbo", "id": "0x0000002D"},
            {"name": "alor-interposer-vm-mtp-overlay.dtbo", "id": "0x0000002D"},
            {"name": "alor-interposer-vm-qrd-overlay.dtbo", "id": "0x0000002D"},
            {"name": "alor-interposer-vm-rcm-overlay.dtbo", "id": "0x0000002D"},
            {"name": "alor-vm-atp-overlay.dtbo", "id": "0x0000002D"},
            {"name": "alor-vm-cdp-overlay.dtbo", "id": "0x0000002D"},
            {"name": "alor-vm-mtp-overlay.dtbo", "id": "0x0000002D"},
            {"name": "alor-vm-qrd-overlay.dtbo", "id": "0x0000002D"},
            {"name": "alor-vm-rcm-overlay.dtbo", "id": "0x0000002D"},
        ],
    },
    "alor-vm": {
        "dtbo_list": [
            # keep sorted
            {"name": "alor-vm-atp-overlay.dtbo"},
            {"name": "alor-vm-cdp-overlay.dtbo"},
            {"name": "alor-vm-mtp-overlay.dtbo"},
            {"name": "alor-vm-qrd-overlay.dtbo"},
            {"name": "alor-vm-rcm-overlay.dtbo"},
        ],
    },
    "alor-oemvm": {
        "dtbo_list": [
            # keep sorted
            {"name": "alor-oemvm-atp-overlay.dtbo"},
            {"name": "alor-oemvm-cdp-overlay.dtbo"},
            {"name": "alor-oemvm-mtp-overlay.dtbo"},
            {"name": "alor-oemvm-qrd-overlay.dtbo"},
            {"name": "alor-oemvm-rcm-overlay.dtbo"},
        ],
    },
    "gen3auto": {
        "dtb_list": [
            # keep sorted
            {"name": "sa8155.dtb"},
            {"name": "sa8155p.dtb"},
            {"name": "sa8155-v2.dtb"},
            {"name": "sa8155p-v2.dtb"},
        ],
        "dtbo_list": [
            # keep sorted
            {"name": "sa8155-adp-air-overlay.dtbo"},
            {"name": "sa8155-adp-star-overlay.dtbo"},
            {"name": "sa8155p-adp-air-overlay.dtbo"},
            {"name": "sa8155p-adp-star-overlay.dtbo"},
        ],
    },
    "sun": {
        "dtb_list": [
            # keep sorted
            {"name": "sun.dtb"},
            {
                "name": "sunp.dtb",
                "apq": True,
            },
            {
                "name": "sunp-v2.dtb",
                "apq": True,
            },
            {"name": "sun-v2.dtb"},
            {"name": "sun-tp.dtb"},
            {"name": "sun-tp-v2.dtb"},
            {
                "name": "sunp-tp.dtb",
                "apq": True,
            },
            {
                "name": "sunp-tp-v2.dtb",
                "apq": True,
            },
        ],
        "dtbo_list": [
            # keep sorted
            {"name": "sun-atp-overlay.dtbo"},
            {"name": "sun-cdp-kiwi-overlay.dtbo"},
            {"name": "sun-cdp-kiwi-v8-overlay.dtbo"},
            {"name": "sun-cdp-nfc-overlay.dtbo"},
            {"name": "sun-cdp-no-display-overlay.dtbo"},
            {"name": "sun-cdp-overlay.dtbo"},
            {"name": "sun-cdp-v8-overlay.dtbo"},
            {"name": "sun-mtp-3.5mm-overlay.dtbo"},
            {"name": "sun-mtp-kiwi-overlay.dtbo"},
            {"name": "sun-mtp-kiwi-v8-overlay.dtbo"},
            {"name": "sun-mtp-nfc-overlay.dtbo"},
            {"name": "sun-mtp-overlay.dtbo"},
            {"name": "sun-mtp-qmp1000-overlay.dtbo"},
            {"name": "sun-mtp-qmp1000-v8-overlay.dtbo"},
            {"name": "sun-mtp-v8-overlay.dtbo"},
            {"name": "sun-qrd-sku1-overlay.dtbo"},
            {"name": "sun-qrd-sku1-v8-overlay.dtbo"},
            {"name": "sun-qrd-sku2-v8-overlay.dtbo"},
            {"name": "sun-rcm-kiwi-overlay.dtbo"},
            {"name": "sun-rcm-kiwi-v8-overlay.dtbo"},
            {"name": "sun-rcm-overlay.dtbo"},
            {"name": "sun-rcm-v8-overlay.dtbo"},
            {"name": "sunp-hdk-overlay.dtbo"},
            {"name": "sun-rumi-overlay.dtbo"},
        ],
        "binary_compatible_with": ["tuna"],
    },
    "tuna": {
        "dtb_list": [
            {"name": "tuna.dtb"},
            {"name": "tuna7.dtb"},
            {
                "name": "tunap.dtb",
                "apq": True,
            },
        ],
        "dtbo_list": [
            {
                "name": "tuna-rumi-overlay.dtbo",
                "apq": False,
            },
            {"name": "tuna-atp-overlay.dtbo"},
            {"name": "tuna-cdp-overlay.dtbo"},
            {"name": "tuna-mtp-kiwi-harmonium-overlay.dtbo"},
            {"name": "tuna-mtp-kiwi-overlay.dtbo"},
            {"name": "tuna-mtp-kiwi-pmd802x-overlay.dtbo"},
            {"name": "tuna-mtp-nfc-overlay.dtbo"},
            {"name": "tuna-mtp-overlay.dtbo"},
            {"name": "tuna-mtp-qmp1000-overlay.dtbo"},
            {"name": "tuna-qrd-overlay.dtbo"},
            {"name": "tuna-rcm-kiwi-overlay.dtbo"},
            {"name": "tuna-rcm-overlay.dtbo"},
        ],
    },
    "parrot-tuivm": {
        "dtb_list": [
            # keep sorted
            {"name": "parrot-vm-rumi.dtb"},
            {"name": "parrot-vm-atp.dtb"},
            {"name": "parrot-vm-idp.dtb"},
            {"name": "parrot-vm-idp-wcn3990.dtb"},
            {"name": "parrot-vm-idp-wcn3990-amoled-rcm.dtb"},
            {"name": "parrot-vm-idp-wcn6750-amoled.dtb"},
            {"name": "parrot-vm-idp-wcn6750-amoled-rcm.dtb"},
            {"name": "parrot-vm-qrd.dtb"},
            {"name": "parrot-vm-qrd-wcn6750.dtb"},
        ],
    },
    "sun-tuivm": {
        "dtb_list": [
            # keep sorted
            {"name": "sun-oemvm-cdp.dtb"},
            {"name": "sun-oemvm-mtp.dtb"},
            {"name": "sun-oemvm-mtp-v8.dtb"},
            {"name": "sun-oemvm-qrd.dtb"},
            {"name": "sun-oemvm-rcm.dtb"},
            {"name": "sunp-oemvm-hdk.dtb"},
            {"name": "sun-oemvm-rumi.dtb"},
            {"name": "sun-vm-cdp.dtb"},
            {"name": "sun-vm-mtp.dtb"},
            {"name": "sun-vm-mtp-v8.dtb"},
            {"name": "sun-vm-qrd.dtb"},
            {"name": "sun-vm-rcm.dtb"},
            {"name": "sunp-vm-hdk.dtb"},
            {"name": "sun-vm-rumi.dtb"},
        ],
        "binary_compatible_with": ["tuna-tuivm"],
    },
    "sun-oemvm": {
        "dtb_list": [
            # keep sorted
            {"name": "sun-oemvm-cdp.dtb"},
            {"name": "sun-oemvm-mtp.dtb"},
            {"name": "sun-oemvm-mtp-v8.dtb"},
            {"name": "sun-oemvm-qrd.dtb"},
            {"name": "sun-oemvm-rcm.dtb"},
            {"name": "sunp-oemvm-hdk.dtb"},
            {"name": "sun-oemvm-rumi.dtb"},
            {"name": "sun-vm-cdp.dtb"},
            {"name": "sun-vm-mtp.dtb"},
            {"name": "sun-vm-mtp-v8.dtb"},
            {"name": "sun-vm-qrd.dtb"},
            {"name": "sun-vm-rcm.dtb"},
            {"name": "sunp-vm-hdk.dtb"},
            {"name": "sun-vm-rumi.dtb"},
        ],
        "binary_compatible_with": ["tuna-oemvm"],
    },
    "sun-vms": {
        "dtb_list": [
            {"name": "sun-oemvm-cdp.dtb"},
            {"name": "sun-oemvm-mtp.dtb"},
            {"name": "sun-oemvm-mtp-v8.dtb"},
            {"name": "sun-oemvm-qrd.dtb"},
            {"name": "sun-oemvm-rcm.dtb"},
            {"name": "sunp-oemvm-hdk.dtb"},
            {"name": "sun-oemvm-rumi.dtb"},
            {"name": "sun-vm-cdp.dtb"},
            {"name": "sun-vm-mtp.dtb"},
            {"name": "sun-vm-mtp-v8.dtb"},
            {"name": "sun-vm-qrd.dtb"},
            {"name": "sun-vm-rcm.dtb"},
            {"name": "sunp-vm-hdk.dtb"},
            {"name": "sun-vm-rumi.dtb"},
        ],
        "dtbo_list": [
            {"name": "sun-oemvm-cdp-overlay.dtbo", "id": "0x00000031"},
            {"name": "sun-oemvm-mtp-overlay.dtbo", "id": "0x00000031"},
            {"name": "sun-oemvm-mtp-v8-overlay.dtbo", "id": "0x00000031"},
            {"name": "sun-oemvm-qrd-overlay.dtbo", "id": "0x00000031"},
            {"name": "sun-oemvm-rcm-overlay.dtbo", "id": "0x00000031"},
            {"name": "sunp-oemvm-hdk-overlay.dtbo", "id": "0x00000031"},
            {"name": "sun-oemvm-rumi-overlay.dtbo", "id": "0x00000031"},
            {"name": "sun-vm-cdp-overlay.dtbo", "id": "0x0000002D"},
            {"name": "sun-vm-mtp-overlay.dtbo", "id": "0x0000002D"},
            {"name": "sun-vm-mtp-v8-overlay.dtbo", "id": "0x0000002D"},
            {"name": "sun-vm-qrd-overlay.dtbo", "id": "0x0000002D"},
            {"name": "sun-vm-rcm-overlay.dtbo", "id": "0x0000002D"},
            {"name": "sunp-vm-hdk-overlay.dtbo", "id": "0x0000002D"},
            {"name": "sun-vm-rumi-overlay.dtbo", "id": "0x0000002D"},
            {"name": "tuna-oemvm-atp-overlay.dtbo", "id": "0x00000031"},
            {"name": "tuna-oemvm-cdp-overlay.dtbo", "id": "0x00000031"},
            {"name": "tuna-oemvm-mtp-overlay.dtbo", "id": "0x00000031"},
            {"name": "tuna-oemvm-mtp-kiwi-overlay.dtbo", "id": "0x00000031"},
            {"name": "tuna-oemvm-mtp-qmp1000-overlay.dtbo", "id": "0x00000031"},
            {"name": "tuna-oemvm-qrd-overlay.dtbo", "id": "0x00000031"},
            {"name": "tuna-oemvm-rcm-overlay.dtbo", "id": "0x00000031"},
            {"name": "tuna-oemvm-rcm-kiwi-overlay.dtbo", "id": "0x00000031"},
            {"name": "tuna-oemvm-rumi-overlay.dtbo", "id": "0x00000031"},
            {"name": "tunap-oemvm-overlay.dtbo", "id": "0x00000031"},
            {"name": "tuna7-oemvm-overlay.dtbo", "id": "0x00000031"},
            {"name": "tuna-vm-atp-overlay.dtbo", "id": "0x0000002D"},
            {"name": "tuna-vm-cdp-overlay.dtbo", "id": "0x0000002D"},
            {"name": "tuna-vm-mtp-overlay.dtbo", "id": "0x0000002D"},
            {"name": "tuna-vm-mtp-kiwi-overlay.dtbo", "id": "0x0000002D"},
            {"name": "tuna-vm-mtp-qmp1000-overlay.dtbo", "id": "0x0000002D"},
            {"name": "tuna-vm-qrd-overlay.dtbo", "id": "0x0000002D"},
            {"name": "tuna-vm-rcm-overlay.dtbo", "id": "0x0000002D"},
            {"name": "tuna-vm-rcm-kiwi-overlay.dtbo", "id": "0x0000002D"},
            {"name": "tuna-vm-rumi-overlay.dtbo", "id": "0x0000002D"},
            {"name": "tunap-vm-overlay.dtbo", "id": "0x0000002D"},
            {"name": "tuna7-vm-overlay.dtbo", "id": "0x0000002D"},
        ],
    },
    "tuna-tuivm": {
        "dtb_list": [
            # keep sorted
            {"name": "tuna-oemvm-atp.dtb"},
            {"name": "tuna-oemvm-cdp.dtb"},
            {"name": "tuna-oemvm-mtp.dtb"},
            {"name": "tuna-oemvm-mtp-kiwi.dtb"},
            {"name": "tuna-oemvm-mtp-qmp1000.dtb"},
            {"name": "tuna-oemvm-qrd.dtb"},
            {"name": "tuna-oemvm-rcm.dtb"},
            {"name": "tuna-oemvm-rcm-kiwi.dtb"},
            {"name": "tuna-oemvm-rumi.dtb"},
            {"name": "tunap-oemvm.dtb"},
            {"name": "tuna7-oemvm.dtb"},
            {"name": "tuna-vm-atp.dtb"},
            {"name": "tuna-vm-cdp.dtb"},
            {"name": "tuna-vm-mtp.dtb"},
            {"name": "tuna-vm-mtp-kiwi.dtb"},
            {"name": "tuna-vm-mtp-qmp1000.dtb"},
            {"name": "tuna-vm-qrd.dtb"},
            {"name": "tuna-vm-rcm.dtb"},
            {"name": "tuna-vm-rcm-kiwi.dtb"},
            {"name": "tuna-vm-rumi.dtb"},
            {"name": "tunap-vm.dtb"},
            {"name": "tuna7-vm.dtb"},
        ],
    },
    "tuna-oemvm": {
        "dtb_list": [
            # keep sorted
            {"name": "tuna-oemvm-atp.dtb"},
            {"name": "tuna-oemvm-cdp.dtb"},
            {"name": "tuna-oemvm-mtp.dtb"},
            {"name": "tuna-oemvm-mtp-kiwi.dtb"},
            {"name": "tuna-oemvm-mtp-qmp1000.dtb"},
            {"name": "tuna-oemvm-qrd.dtb"},
            {"name": "tuna-oemvm-rcm.dtb"},
            {"name": "tuna-oemvm-rcm-kiwi.dtb"},
            {"name": "tuna-oemvm-rumi.dtb"},
            {"name": "tunap-oemvm.dtb"},
            {"name": "tuna7-oemvm.dtb"},
            {"name": "tuna-vm-atp.dtb"},
            {"name": "tuna-vm-cdp.dtb"},
            {"name": "tuna-vm-mtp.dtb"},
            {"name": "tuna-vm-mtp-kiwi.dtb"},
            {"name": "tuna-vm-mtp-qmp1000.dtb"},
            {"name": "tuna-vm-qrd.dtb"},
            {"name": "tuna-vm-rcm.dtb"},
            {"name": "tuna-vm-rcm-kiwi.dtb"},
            {"name": "tuna-vm-rumi.dtb"},
            {"name": "tunap-vm.dtb"},
            {"name": "tuna7-vm.dtb"},
        ],
    },
    "pineapple": {
        "dtb_list": [
            {"name": "pineapple.dtb"},
            {"name": "pineapple-v2.dtb"},
            {
                "name": "pineapplep.dtb",
                "apq": True,
            },
            {
                "name": "pineapplep-v2.dtb",
                "apq": True,
            },
        ],
        "dtbo_list": [
            {"name": "pineapple-atp-overlay.dtbo"},
            {"name": "pineapple-cdp-nfc-overlay.dtbo"},
            {"name": "pineapple-cdp-overlay.dtbo"},
            {"name": "pineapple-mtp-nfc-overlay.dtbo"},
            {"name": "pineapple-mtp-overlay.dtbo"},
            {"name": "pineapple-qrd-overlay.dtbo"},
            {"name": "pineapple-rcm-overlay.dtbo"},
            {
                "name": "pineapple-rumi-overlay.dtbo",
                "apq": False,
            },
        ],
    },
    "pineapple-tuivm": {
        "dtb_list": [
            {"name": "pineapple-oemvm-cdp.dtb"},
            {"name": "pineapple-oemvm-mtp.dtb"},
            {"name": "pineapple-oemvm-qrd.dtb"},
            {"name": "pineapple-oemvm-rumi.dtb"},
            {"name": "pineapple-vm-cdp.dtb"},
            {"name": "pineapple-vm-mtp.dtb"},
            {"name": "pineapple-vm-qrd.dtb"},
            {"name": "pineapple-vm-rumi.dtb"},
        ],
    },
    "pineapple-oemvm": {
        "dtb_list": [
            {"name": "pineapple-oemvm-cdp.dtb"},
            {"name": "pineapple-oemvm-mtp.dtb"},
            {"name": "pineapple-oemvm-qrd.dtb"},
            {"name": "pineapple-oemvm-rumi.dtb"},
            {"name": "pineapple-vm-cdp.dtb"},
            {"name": "pineapple-vm-mtp.dtb"},
            {"name": "pineapple-vm-qrd.dtb"},
            {"name": "pineapple-vm-rumi.dtb"},
        ],
    },
    "vienna": {
        "dtb_list": [
            # keep sorted
            {"name": "vienna.dtb"},
            {"name": "vienna-low-ram.dtb"},
            {
                "name": "viennap.dtb",
                "apq": True,
            },
            {
                "name": "viennap-low-ram.dtb",
                "apq": True,
            },
        ],
        "dtbo_list": [
            # keep sorted
            {"name": "vienna-atp-no-cam-overlay.dtbo"},
            {"name": "vienna-atp-no-cam-overlay-pmw6100-v2.dtbo"},
            {"name": "vienna-atp-overlay.dtbo"},
            {"name": "vienna-atp-overlay-pmw6100-v2.dtbo"},
            {"name": "vienna-idp-no-cam-overlay.dtbo"},
            {"name": "vienna-idp-no-cam-overlay-pmw6100-v2.dtbo"},
            {"name": "vienna-idp-overlay.dtbo"},
            {"name": "vienna-idp-overlay-pmw6100-v2.dtbo"},
            {"name": "vienna-idp-se8-overlay.dtbo"},
            {"name": "vienna-idp-se8-overlay-pmw6100-v2.dtbo"},
            {"name": "vienna-rcm-no-cam-overlay.dtbo"},
            {"name": "vienna-rcm-no-cam-overlay-pmw6100-v2.dtbo"},
            {"name": "vienna-rcm-overlay.dtbo"},
            {"name": "vienna-rcm-overlay-pmw6100-v2.dtbo"},
            {"name": "vienna-rumi-overlay.dtbo"},
            {"name": "vienna-rumi-overlay-pmw6100-v2.dtbo"},
            {"name": "vienna-wdp-ddsip-overlay.dtbo"},
            {"name": "vienna-wdp-ddsip-overlay-pmw6100-v2.dtbo"},
            {"name": "vienna-wdp-no-cam-overlay.dtbo"},
            {"name": "vienna-wdp-no-cam-overlay-pmw6100-v2.dtbo"},
            {"name": "vienna-wdp-overlay.dtbo"},
            {"name": "vienna-wdp-overlay-pmw6100-v2.dtbo"},
            {"name": "vienna-wdp-se8-overlay.dtbo"},
            {"name": "vienna-wdp-se8-overlay-pmw6100-v2.dtbo"},
            {"name": "vienna-wrd-no-cam-overlay.dtbo"},
            {"name": "vienna-wrd-no-cam-overlay-pmw6100-v2.dtbo"},
            {"name": "vienna-wrd-ddsip-overlay.dtbo"},
            {"name": "vienna-wrd-ddsip-overlay-pmw6100-v2.dtbo"},
            {"name": "vienna-wrd-overlay.dtbo"},
            {"name": "vienna-wrd-overlay-pmw6100-v2.dtbo"},
        ],
    },
    "vienna-le": {
        "dtb_list": [
            # keep sorted
            {"name": "vienna.dtb"},
            {"name": "vienna-low-ram.dtb"},
            {
                "name": "viennap.dtb",
                "apq": True,
            },
            {
                "name": "viennap-low-ram.dtb",
                "apq": True,
            },
        ],
        "dtbo_list": [
            # keep sorted
            {"name": "vienna-atp-no-cam-overlay.dtbo"},
            {"name": "vienna-atp-no-cam-overlay-pmw6100-v2.dtbo"},
            {"name": "vienna-atp-overlay.dtbo"},
            {"name": "vienna-atp-overlay-pmw6100-v2.dtbo"},
            {"name": "vienna-idp-no-cam-overlay.dtbo"},
            {"name": "vienna-idp-no-cam-overlay-pmw6100-v2.dtbo"},
            {"name": "vienna-idp-overlay.dtbo"},
            {"name": "vienna-idp-overlay-pmw6100-v2.dtbo"},
            {"name": "vienna-idp-se8-overlay.dtbo"},
            {"name": "vienna-idp-se8-overlay-pmw6100-v2.dtbo"},
            {"name": "vienna-rcm-no-cam-overlay-le.dtbo"},
            {"name": "vienna-rcm-no-cam-overlay-pmw6100-v2-le.dtbo"},
            {"name": "vienna-rcm-overlay-le.dtbo"},
            {"name": "vienna-rcm-overlay-pmw6100-v2-le.dtbo"},
            {"name": "vienna-rumi-overlay.dtbo"},
            {"name": "vienna-rumi-overlay-pmw6100-v2.dtbo"},
            {"name": "vienna-wdp-ddsip-overlay-le.dtbo"},
            {"name": "vienna-wdp-ddsip-overlay-pmw6100-v2-le.dtbo"},
            {"name": "vienna-wdp-no-cam-overlay-le.dtbo"},
            {"name": "vienna-wdp-no-cam-overlay-pmw6100-v2-le.dtbo"},
            {"name": "vienna-wdp-overlay-le.dtbo"},
            {"name": "vienna-wdp-overlay-pmw6100-v2-le.dtbo"},
            {"name": "vienna-wdp-se8-overlay-le.dtbo"},
            {"name": "vienna-wdp-se8-overlay-pmw6100-v2-le.dtbo"},
            {"name": "vienna-wrd-no-cam-overlay-le.dtbo"},
            {"name": "vienna-wrd-no-cam-overlay-pmw6100-v2-le.dtbo"},
            {"name": "vienna-wrd-ddsip-overlay-le.dtbo"},
            {"name": "vienna-wrd-ddsip-overlay-pmw6100-v2-le.dtbo"},
            {"name": "vienna-wrd-overlay-le.dtbo"},
            {"name": "vienna-wrd-overlay-pmw6100-v2-le.dtbo"},
        ],
    },
    "parrot": {
        "dtb_list": [
            # keep sorted
            {"name": "parrot.dtb"},
            {"name": "parrotp.dtb"},
            {"name": "parrot-sg.dtb"},
            {"name": "parrotp-sg.dtb"},
            {"name": "parrot-4gb.dtb"},
        ],
        "dtbo_list": [
            # keep sorted
            {"name": "parrot-rumi-overlay.dtbo"},
            {"name": "parrot-atp-overlay.dtbo"},
            {"name": "parrot-idp-overlay.dtbo"},
            {"name": "parrot-idp-wcn3990-overlay.dtbo"},
            {"name": "parrot-idp-wcn3990-amoled-rcm-overlay.dtbo"},
            {"name": "parrot-idp-wcn6750-amoled-rcm-overlay.dtbo"},
            {"name": "parrot-idp-wcn6750-amoled-overlay.dtbo"},
            {"name": "parrot-idp-nopmi-overlay.dtbo"},
            {"name": "parrot-idp-pm8350b-overlay.dtbo"},
            {"name": "parrot-qrd-overlay.dtbo"},
            {"name": "parrot-qrd-wcn6750-overlay.dtbo"},
            {"name": "parrot-qrd-nopmi-overlay.dtbo"},
            {"name": "parrot-qrd-pm8350b-overlay.dtbo"},
            {"name": "parrot-idp-4gb-overlay.dtbo"},
            {"name": "parrot-idp-wcn3990-4gb-overlay.dtbo"},
            {"name": "parrot-idp-wcn3990-amoled-rcm-4gb-overlay.dtbo"},
            {"name": "parrot-idp-wcn6750-amoled-rcm-4gb-overlay.dtbo"},
            {"name": "parrot-idp-wcn6750-amoled-4gb-overlay.dtbo"},
            {"name": "parrot-qrd-4gb-overlay.dtbo"},
            {"name": "parrot-qrd-wcn6750-4gb-overlay.dtbo"},
            {"name": "parrot-idp-wcn6755-amoled-rcm-overlay.dtbo"},
            {"name": "parrot-idp-wcn6755-overlay.dtbo"},
            {"name": "parrot-qrd-wcn6755-overlay.dtbo"},
            {"name": "parrot-idp-wcn6755-pm8350b-overlay.dtbo"},
            {"name": "parrot-idp-wcn6755-nopmi-overlay.dtbo"},
        ],
    },
    "pikachu": {
        "dtb_list": [
            {"name": "pikachu.dtb"},
        ],
        "dtbo_list": [
            {
                "name": "pikachu-rumi-overlay.dtbo",
            },
        ],
    },
    "colibri": {
        "dtb_list": [
            # keep sorted
            {"name": "colibri.dtb"},
        ],
        "dtbo_list": [
            # keep sorted
            {"name": "colibri-rumi-overlay.dtbo"},
        ],
    },
}
_platform_map["art16k"] = _platform_map["art"]

def _get_dtb_lists(target, dt_overlay_supported):
    if not target in _platform_map:
        fail("{} not in device tree platform map!".format(target))

    ret = {
        "dtb_list": [],
        "dtbo_list": [],
    }

    for dtb_node in [target] + _platform_map[target].get("binary_compatible_with", []):
        ret["dtb_list"].extend(_platform_map[dtb_node].get("dtb_list", []))
        if dt_overlay_supported:
            ret["dtbo_list"].extend(_platform_map[dtb_node].get("dtbo_list", []))
        else:
            # Translate the dtbo list into dtbs we can append to main dtb_list
            for dtb in _platform_map[dtb_node].get("dtb_list", []):
                dtb_base = dtb["name"].replace(".dtb", "")
                for dtbo in _platform_map[dtb_node].get("dtbo_list", []):
                    if not dtbo.get("apq", True) and dtb.get("apq", False):
                        continue

                    dtbo_base = dtbo["name"].replace(".dtbo", "")
                    ret["dtb_list"].append({"name": "{}-{}.dtb".format(dtb_base, dtbo_base)})

    return ret

def get_dtb_list(target, dt_overlay_supported = True):
    return [dtb["name"] for dtb in _get_dtb_lists(target, dt_overlay_supported).get("dtb_list", [])]

def get_dtbo_list(target, dt_overlay_supported = True):
    return [dtb["name"] for dtb in _get_dtb_lists(target, dt_overlay_supported).get("dtbo_list", [])]

def get_all_targets_list():
    targets = []
    for t in _platform_map:
        targets += [t]

    return targets

def get_dtbo_ids(target, dt_overlay_supported = True):
    ids = []
    for dtb_node in [target] + _platform_map[target].get("binary_compatible_with", []):
        for dtbo in _platform_map[dtb_node].get("dtbo_list", []):
            ids.append(dtbo.get("id", "0x00000000"))
    return ids
