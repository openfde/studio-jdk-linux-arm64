load("@rules_java//toolchains:default_java_toolchain.bzl", "default_java_toolchain")
load("//prebuilts/studio/jdk:prebuilt_java_toolchain.bzl", "prebuilt_java_runtime")
load("//tools/adt/idea/studio:studio.bzl", "studio_data")

package(default_visibility = ["//visibility:public"])

prebuilt_java_runtime(
    name = "jbr-next",
    version = 21,
)

studio_data(
    name = "bundle",
    files_linux = glob(["linux/**"]),
    files_mac = glob(["mac/**"]),
    files_mac_arm = glob(["mac-arm64/**"]),
    files_win = glob(["win/**"]),
    mappings = {
        "prebuilts/studio/jdk/jbr-next/linux/": "",
        "prebuilts/studio/jdk/jbr-next/mac/": "",
        "prebuilts/studio/jdk/jbr-next/mac-arm64/": "",
        "prebuilts/studio/jdk/jbr-next/win/": "",
    },
)

default_java_toolchain(
    name = "java8_compile_toolchain",
    bootclasspath = ["//prebuilts/studio/jdk/jdk8:bootclasspath"],
    java_runtime = ":java_runtime",
    source_version = "8",
    target_version = "8",
)

default_java_toolchain(
    name = "java11_compile_toolchain",
    bootclasspath = ["//prebuilts/studio/jdk/jdk11:bootclasspath"],
    java_runtime = ":java_runtime",
    source_version = "11",
    target_version = "11",
)

default_java_toolchain(
    name = "java17_compile_toolchain",
    bootclasspath = ["//prebuilts/studio/jdk/jdk17:bootclasspath"],
    java_runtime = ":java_runtime",
    source_version = "17",
    target_version = "17",
)

default_java_toolchain(
    name = "java21_compile_toolchain",
    bootclasspath = [":bootclasspath"],
    java_runtime = ":java_runtime",
    source_version = "21",
    target_version = "21",
)
