load("@rules_java//java:defs.bzl", "java_package_configuration")
load("@rules_java//toolchains:default_java_toolchain.bzl", "default_java_toolchain")
load("//prebuilts/studio/jdk:prebuilt_java_toolchain.bzl", "prebuilt_java_runtime")
load("//tools/adt/idea/studio:studio.bzl", "studio_data")

package(default_visibility = ["//visibility:public"])

prebuilt_java_runtime(
    name = "jbr25",
    version = 25,
    # arm64 port: prebuilts/studio/jdk/jbr25/linux ships x86_64 binaries;
    # the aarch64 JDK lives in linux-arm64. Without this, :java_runtime and
    # :bootclasspath invoke linux/bin/javac (x86 ELF) on an aarch64 exec
    # platform and Bazel reports 'ELF: not found / Syntax error'. Do NOT set
    # linux_home in the shared macro: the other JDKs have their linux/ dirs
    # replaced with aarch64 binaries already.
    linux_home = "linux-arm64",
)

studio_data(
    name = "bundle",
    files_linux = glob(["linux-arm64/**"]),
    files_mac = glob(["mac/**"]),
    files_mac_arm = glob(["mac-arm64/**"]),
    files_win = glob(["win/**"]),
    mappings = {
        "prebuilts/studio/jdk/jbr25/linux-arm64/": "",
        "prebuilts/studio/jdk/jbr25/mac/": "",
        "prebuilts/studio/jdk/jbr25/mac-arm64/": "",
        "prebuilts/studio/jdk/jbr25/win/": "",
    },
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
    bootclasspath = ["//prebuilts/studio/jdk/jbr-next:bootclasspath"],
    java_runtime = ":java_runtime",
    source_version = "21",
    target_version = "21",
)

default_java_toolchain(
    name = "java25_compile_toolchain",
    bootclasspath = [":bootclasspath"],
    java_runtime = ":java_runtime",
    package_configuration = [":r8_compatible_config"],
    source_version = "25",
    target_version = "25",
)

# TODO(b/553745405): We are stuck on an old version of R8 (chosen by @rules_android) which doesn't support Java 25 bytecode yet.
# Thus we need to pin a few targets to Java 21. Normally this is done at the target level, but Protobuf targets
# don't support custom Javac opts. So, instead we pin all Protobuf/R8-related targets here. For reference,
# R8 added support for Java 25 in b/409949439 (and hopefully we receive that fix by upgrading @rules_android later).
java_package_configuration(
    name = "r8_compatible_config",
    javacopts = ["--release=21"],
    packages = [":r8_compatible_packages"],
)

package_group(
    name = "r8_compatible_packages",
    packages = [
        "//tools/vendor/robo/...",
        "@com_google_protobuf//...",
    ],
)
