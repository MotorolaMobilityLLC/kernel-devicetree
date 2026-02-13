load("@rules_devicetree//devicetree:dtb.bzl", "dtb")
load("@rules_devicetree//devicetree:dtbo.bzl", "dtbo")
load("@rules_pkg//pkg:install.bzl", "pkg_install")
load("@rules_pkg//pkg:mappings.bzl", "pkg_files", "strip_prefix")
load(
    ":qcom/platform_map.bzl",
    "get_all_targets_list",
    "get_dtb_list",
    "get_dtbo_list",
)

def to_src(dt_file):
    if dt_file[-4:] == "dtbo":
        return dt_file[:-4] + "dtso"
    elif dt_file[-3:] == "dtb":
        return dt_file[:-3] + "dts"

def define_all_dtbs(target):
    base_target = target.split("_")[0] if "_" in target else target
    dtbs = get_dtb_list(base_target)

    for dtb_name in dtbs:
        dtb(
            name = "{}_{}".format(base_target, dtb_name.replace("/", "_")),
            srcs = ["qcom/{}".format(to_src(dtb_name))],
            generate_symbols = True,
            deps = ["all_kp_dtsi"],
        )
    return dtbs

def define_all_dtbos(target):
    base_target = target.split("_")[0] if "_" in target else target
    dtbos = get_dtbo_list(base_target)

    for dtbo_name in dtbos:
        dtbo(
            name = "{}_{}".format(base_target, dtbo_name.replace("/", "_")),
            srcs = ["qcom/{}".format(to_src(dtbo_name))],
            dtcopts = ["-@"],
            deps = ["all_kp_dtsi"],
        )
    return dtbos

def define_target(target, dtbos, dtbs):
    target_dtbo_list = ["{}_{}".format(target, name.replace("/", "_")) for name in dtbos]

    target_dtb_list = ["{}_{}".format(target, name.replace("/", "_")) for name in dtbs]

    base_target = target.split("_")[0] if "_" in target else target

    target_dt_bins = target_dtbo_list + target_dtb_list

    native.filegroup(
        name = "{}_dtb_bins".format(base_target),
        srcs = target_dtb_list,
    )

    native.filegroup(
        name = "{}_dtbos".format(base_target),
        srcs = target_dtbo_list,
    )

    pkg_files(
        name = "{}_dt_files".format(base_target),
        srcs = target_dt_bins,
        visibility = ["//visibility:private"],
        renames = {
            src: "_".join(src.split("_")[1:])
            for src in target_dt_bins
        },
    )

    pkg_install(
        name = "{}_dtbos_dist".format(base_target),
        srcs = ["{}_dt_files".format(target)],
        destdir = "out/target/product/{}/dlkm/lib/modules".format(target),
    )

def define_all_targets():
    target_list = get_all_targets_list()
    for t in target_list:
        dtbs = define_all_dtbs(t)
        dtbos = define_all_dtbos(t)
        define_target(t, dtbos, dtbs)
