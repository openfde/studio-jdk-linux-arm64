load("@rules_java//toolchains:default_java_toolchain.bzl", "default_java_toolchain")
load("//prebuilts/studio/jdk:prebuilt_java_toolchain.bzl", "prebuilt_java_runtime")

package(default_visibility = ["//prebuilts/studio/jdk:__subpackages__"])

prebuilt_java_runtime(
    name = "jdk11",
    bootstrap_toolchain = False,
    version = 11,
)

default_java_toolchain(
    name = "java11_compile_toolchain",
    bootclasspath = [":bootclasspath"],
    java_runtime = ":java_runtime",
    source_version = "11",
    target_version = "11",
)
