load("@rules_java//toolchains:default_java_toolchain.bzl", "VANILLA_TOOLCHAIN_CONFIGURATION", "default_java_toolchain")
load("//prebuilts/studio/jdk:prebuilt_java_toolchain.bzl", "prebuilt_java_runtime")

package(default_visibility = ["//visibility:public"])

prebuilt_java_runtime(
    name = "jdk8",
    bootstrap_toolchain = False,
    linux_home = "linux",
    mac_arm64_home = "mac",
    mac_x86_home = "mac",
    version = 8,
    windows_home = "win64",
)

filegroup(
    name = "langtools",
    srcs = select({
        "@platforms//os:macos": [
            "mac/Contents/Home/jre/lib/jce.jar",
            "mac/Contents/Home/lib/tools.jar",
        ],
        "@platforms//os:windows": [
            "win64/jre/lib/jce.jar",
            "win64/lib/tools.jar",
        ],
        "@platforms//os:linux": [
            "linux/jre/lib/jce.jar",
            "linux/lib/tools.jar",
        ],
    }),
)

cc_library(
    name = "jni_headers",
    srcs = [],
    hdrs = select({
        "@platforms//os:macos": glob(["mac/Contents/Home/include/**/*.h"]),
        "@platforms//os:windows": glob(["win64/include/**/*.h"]),
        "@platforms//os:android": glob(["android/include/*.h"]),
        "@platforms//os:linux": glob(["linux/include/**/*.h"]),
    }),
    includes = select({
        "@platforms//os:macos": [
            "mac/Contents/Home/include",
            "mac/Contents/Home/include/darwin",
        ],
        "@platforms//os:windows": [
            "win64/include",
            "win64/include/win32",
            "win64/include/win32/bridge",
        ],
        "@platforms//os:android": [
            "android/include",
        ],
        "@platforms//os:linux": [
            "linux/include",
            "linux/include/linux",
        ],
    }),
)

default_java_toolchain(
    name = "java8_compile_toolchain",
    bootclasspath = [":bootclasspath"],
    configuration = VANILLA_TOOLCHAIN_CONFIGURATION,
    java_runtime = ":java_runtime",
    misc = dict(),
    source_version = "8",
    target_version = "8",
)
