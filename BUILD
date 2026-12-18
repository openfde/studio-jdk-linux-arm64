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
        "mock-jdk17/jre/lib/rt.jar",
        "mock-jdk17/src.zip",
    ],
)

string_flag(
    name = "jdk_bundle_version",
    build_setting_default = "21",
    visibility = ["//visibility:private"],
)

config_setting(
    name = "jdk_bundle_config_21",
    flag_values = {
        ":jdk_bundle_version": "21",
    },
    visibility = ["//visibility:private"],
)

config_setting(
    name = "jdk_bundle_config_25",
    flag_values = {
        ":jdk_bundle_version": "25",
    },
    visibility = ["//visibility:private"],
)

# JetBrainsRuntime that is bundled with Android Studio
alias(
    name = "jdk-bundle",
    actual = select({
        ":jdk_bundle_config_21": "//prebuilts/studio/jdk/jbr-next:bundle",
        ":jdk_bundle_config_25": "//prebuilts/studio/jdk/jbr25:bundle",
    }),
)

alias(
    name = "jdk21",
    actual = "//prebuilts/studio/jdk/jbr-next:jdk_runtime_files",
)

alias(
    name = "jni_headers",
    actual = "//prebuilts/studio/jdk/jni_headers",
)

# Compile toolchains

string_flag(
    name = "java_compile_toolchain_set",
    build_setting_default = "jdk25",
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
    name = "compile_set_jdk25",
    flag_values = {
        ":java_compile_toolchain_set": "jdk25",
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
    name = "java17_compile_toolchain_definition",
    actual = select({
        ":compile_set_jdk21": "//prebuilts/studio/jdk/jbr-next:java17_compile_toolchain_definition",
        ":compile_set_jdk25": "//prebuilts/studio/jdk/jbr25:java17_compile_toolchain_definition",
        ":compile_set_native": "//prebuilts/studio/jdk/jdk17:java17_compile_toolchain_definition",
    }),
)

alias(
    name = "java17_compile_toolchain",
    actual = select({
        ":compile_set_jdk21": "//prebuilts/studio/jdk/jbr-next:java17_compile_toolchain",
        ":compile_set_jdk25": "//prebuilts/studio/jdk/jbr25:java17_compile_toolchain",
        ":compile_set_native": "//prebuilts/studio/jdk/jdk17:java17_compile_toolchain",
    }),
)

alias(
    name = "java21_compile_toolchain_definition",
    actual = select({
        ":compile_set_jdk21": "//prebuilts/studio/jdk/jbr-next:java21_compile_toolchain_definition",
        ":compile_set_jdk25": "//prebuilts/studio/jdk/jbr25:java21_compile_toolchain_definition",
        ":compile_set_native": "//prebuilts/studio/jdk/jbr-next:java21_compile_toolchain_definition",
    }),
)

alias(
    name = "java21_compile_toolchain",
    actual = select({
        ":compile_set_jdk21": "//prebuilts/studio/jdk/jbr-next:java21_compile_toolchain",
        ":compile_set_jdk25": "//prebuilts/studio/jdk/jbr25:java21_compile_toolchain",
        ":compile_set_native": "//prebuilts/studio/jdk/jbr-next:java21_compile_toolchain",
    }),
)

alias(
    name = "java25_compile_toolchain_definition",
    actual = select({
        ":compile_set_jdk25": "//prebuilts/studio/jdk/jbr25:java25_compile_toolchain_definition",
    }),
)

alias(
    name = "java25_compile_toolchain",
    actual = select({
        ":compile_set_jdk25": "//prebuilts/studio/jdk/jbr25:java25_compile_toolchain",
    }),
)
