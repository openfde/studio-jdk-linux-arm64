"""Rules for importing a prebuilt JDK."""

load("@rules_java//java/toolchains:java_runtime.bzl", "java_runtime")
load("//prebuilts/studio/jdk/bootclasspath:bootclasspath.bzl", _bootclasspath = "bootclasspath")

def prebuilt_java_runtime(version, name, linux_home = "linux", mac_x86_home = "mac", mac_arm64_home = "mac-arm64", windows_home = "win", bootstrap_toolchain = True, visibility = ["//visibility:public"]):
    """Defines a java_runtime target together with filegroup of runtime files and runtime toolchain definitions.

    Args:
      name: name for '--java_runtime_version' setting argument.
      version: Version of the JDK.
      linux_home: Path to the Linux JDK.
      mac_x86_home: Path to the Mac x86 JDK.
      mac_arm64_home: Path to the Mac arm64 JDK.
      windows_home: Path to the Linux JDK.
      bootstrap_toolchain: wether to create bootstrap toolchain
      visibility: visibility of the 'jdk_runtime_files' and 'java_runtime' targets.
    """

    native.filegroup(
        name = "jdk_runtime_files",
        srcs = ["BUILD"] + select({
            "//prebuilts/studio/jdk:macos-arm64": native.glob([mac_arm64_home + "/**"]),
            "//prebuilts/studio/jdk:macos-x86_64": native.glob([mac_x86_home + "/**"]),
            "@platforms//os:windows": native.glob([windows_home + "/**"]),
            "@platforms//os:linux": native.glob([linux_home + "/**"]),
            "@platforms//os:android": native.glob([linux_home + "/**"]),
        }),
        visibility = visibility,
    )

    # used by 'iml_module' rule in tools/base/bazel/bazel.bzl
    java_runtime(
        name = "java_runtime",
        srcs = select({
            "//prebuilts/studio/jdk:macos-arm64": native.glob([mac_arm64_home + "/**"]),
            "//prebuilts/studio/jdk:macos-x86_64": native.glob([mac_x86_home + "/**"]),
            "@platforms//os:windows": native.glob([windows_home + "/**"]),
            "@platforms//os:linux": native.glob([linux_home + "/**"]),
            "@platforms//os:android": native.glob([linux_home + "/**"]),
        }),
        java_home = select({
            "//prebuilts/studio/jdk:macos-arm64": mac_arm64_home + "/Contents/Home",
            "//prebuilts/studio/jdk:macos-x86_64": mac_x86_home + "/Contents/Home",
            "@platforms//os:windows": windows_home,
            "@platforms//os:linux": linux_home,
            "@platforms//os:android": linux_home,
        }),
        version = version,
        visibility = visibility,
    )

    # Used to contruct compile toolchain with javac from other JDK
    _bootclasspath(
        name = "bootclasspath",
        src = "@rules_java//toolchains:DumpPlatformClassPath.java",
        host_javabase = ":java_runtime",
        target_javabase = ":java_runtime",
        visibility = ["//prebuilts/studio/jdk:__subpackages__"],
    )

    native.config_setting(
        name = "java_runtime_version_setting",
        values = {"java_runtime_version": str(version)},
        visibility = ["//visibility:private"],
    )

    native.config_setting(
        name = "java_runtime_name_setting",
        values = {"java_runtime_version": name},
        visibility = ["//visibility:private"],
    )

    native.alias(
        name = "java_runtime_settings_alias",
        actual = select({
            "java_runtime_version_setting": "java_runtime_version_setting",
            "//conditions:default": "java_runtime_name_setting",
        }),
        visibility = ["//visibility:private"],
    )

    native.toolchain(
        name = "runtime_toolchain_definition",
        target_settings = [":java_runtime_settings_alias"],
        toolchain = "java_runtime",
        toolchain_type = "@bazel_tools//tools/jdk:runtime_toolchain_type",
        visibility = ["//prebuilts/studio/jdk:__subpackages__"],
    )

    if bootstrap_toolchain:
        native.toolchain(
            name = "bootstrap_runtime_toolchain_definition",
            target_settings = [":java_runtime_settings_alias"],
            toolchain = ":java_runtime",
            toolchain_type = "@bazel_tools//tools/jdk:bootstrap_runtime_toolchain_type",
            visibility = ["//prebuilts/studio/jdk:__subpackages__"],
        )
