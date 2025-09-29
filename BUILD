load("@bazel_skylib//rules:common_settings.bzl", "string_flag")

package(default_visibility = ["//visibility:public"])

config_setting(
    name = "macos-arm64",
    constraint_values = [
        "@platforms//os:macos",
        "@platforms//cpu:arm64",
    ],
    visibility = [":__subpackages__"],
)

config_setting(
    name = "macos-x86_64",
    constraint_values = [
        "@platforms//os:macos",
        "@platforms//cpu:x86_64",
    ],
    visibility = [":__subpackages__"],
)

filegroup(
    name = "mock-jdk17",
    srcs = [
        "mock-jdk17/jre/lib/annotations.jar",
        "mock-jdk17/jre/lib/rt.jar",
        "mock-jdk17/src.zip",
    ],
)

string_flag(
    name = "jdk_bundle_version",
    build_setting_default = "current",
    visibility = ["//visibility:private"],
)

config_setting(
    name = "current_jdk_bundle_config",
    flag_values = {
        ":jdk_bundle_version": "current",
    },
    visibility = ["//visibility:private"],
)

config_setting(
    name = "next_jdk_bundle_config",
    flag_values = {
        ":jdk_bundle_version": "next",
    },
    visibility = ["//visibility:private"],
)

# JetBrainsRuntime that is bundled with Android Studio
alias(
    name = "jdk-bundle",
    actual = select({
        ":current_jdk_bundle_config": "//prebuilts/studio/jdk/jdk17-runtime:jdk-bundle",
        ":next_jdk_bundle_config": "//prebuilts/studio/jdk/jbr-next:bundle",
    }),
)

alias(
    name = "jdk21",
    actual = "//prebuilts/studio/jdk/jbr-next:jdk_runtime_files",
)

alias(
    name = "jni_headers",
    actual = "//prebuilts/studio/jdk/jdk8:jni_headers",
)

# Compile toolchains
# TODO test for compile toolchain bytecode version and boolclasspath

string_flag(
    name = "java_compile_toolchain_set",
    build_setting_default = "jdk17",
    visibility = ["//visibility:private"],
)

config_setting(
    name = "compile_set_jdk17",
    flag_values = {
        ":java_compile_toolchain_set": "jdk17",
    },
    visibility = ["//visibility:private"],
)

config_setting(
    name = "compile_set_jdk21",
    flag_values = {
        ":java_compile_toolchain_set": "jdk21",
    },
    visibility = ["//visibility:private"],
)

config_setting(
    name = "compile_set_native",
    flag_values = {
        ":java_compile_toolchain_set": "native",
    },
    visibility = ["//visibility:private"],
)

alias(
    name = "java8_compile_toolchain_definition",
    actual = select({
        ":compile_set_jdk17": "//prebuilts/studio/jdk/jdk17:java8_compile_toolchain_definition",
        ":compile_set_jdk21": "//prebuilts/studio/jdk/jbr-next:java8_compile_toolchain_definition",
        ":compile_set_native": "//prebuilts/studio/jdk/jdk8:java8_compile_toolchain_definition",
    }),
)

alias(
    name = "java8_compile_toolchain",
    actual = select({
        ":compile_set_jdk17": "//prebuilts/studio/jdk/jdk17:java8_compile_toolchain",
        ":compile_set_jdk21": "//prebuilts/studio/jdk/jbr-next:java8_compile_toolchain",
        ":compile_set_native": "//prebuilts/studio/jdk/jdk8:java8_compile_toolchain",
    }),
)

alias(
    name = "java11_compile_toolchain_definition",
    actual = select({
        ":compile_set_jdk17": "//prebuilts/studio/jdk/jdk17:java11_compile_toolchain_definition",
        ":compile_set_jdk21": "//prebuilts/studio/jdk/jbr-next:java11_compile_toolchain_definition",
        ":compile_set_native": "//prebuilts/studio/jdk/jdk11:java11_compile_toolchain_definition",
    }),
)

alias(
    name = "java11_compile_toolchain",
    actual = select({
        ":compile_set_jdk17": "//prebuilts/studio/jdk/jdk17:java11_compile_toolchain",
        ":compile_set_jdk21": "//prebuilts/studio/jdk/jbr-next:java11_compile_toolchain",
        ":compile_set_native": "//prebuilts/studio/jdk/jdk11:java11_compile_toolchain",
    }),
)

alias(
    name = "java17_compile_toolchain_definition",
    actual = select({
        ":compile_set_jdk17": "//prebuilts/studio/jdk/jdk17:java17_compile_toolchain_definition",
        ":compile_set_jdk21": "//prebuilts/studio/jdk/jbr-next:java17_compile_toolchain_definition",
        ":compile_set_native": "//prebuilts/studio/jdk/jdk17:java17_compile_toolchain_definition",
    }),
)

alias(
    name = "java17_compile_toolchain",
    actual = select({
        ":compile_set_jdk17": "//prebuilts/studio/jdk/jdk17:java17_compile_toolchain",
        ":compile_set_jdk21": "//prebuilts/studio/jdk/jbr-next:java17_compile_toolchain",
        ":compile_set_native": "//prebuilts/studio/jdk/jdk17:java17_compile_toolchain",
    }),
)

alias(
    name = "java21_compile_toolchain_definition",
    actual = "//prebuilts/studio/jdk/jbr-next:java21_compile_toolchain_definition",
)

alias(
    name = "java21_compile_toolchain",
    actual = "//prebuilts/studio/jdk/jbr-next:java21_compile_toolchain",
)
