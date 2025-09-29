load("//tools/adt/idea/studio:studio.bzl", "studio_data")

studio_data(
    name = "jdk-bundle",
    files_linux = glob(["linux/**"]),
    files_mac = glob(["mac/**"]),
    files_mac_arm = glob(["mac-arm64/**"]),
    files_win = glob(["win/**"]),
    mappings = {
        "prebuilts/studio/jdk/jdk17-runtime/linux/": "",
        "prebuilts/studio/jdk/jdk17-runtime/mac/": "",
        "prebuilts/studio/jdk/jdk17-runtime/mac-arm64/": "",
        "prebuilts/studio/jdk/jdk17-runtime/win/": "",
    },
    visibility = ["//visibility:public"],
)
