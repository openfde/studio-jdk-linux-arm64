load("@rules_java//toolchains:default_java_toolchain.bzl", "default_java_toolchain")
load("//prebuilts/studio/jdk:prebuilt_java_toolchain.bzl", "prebuilt_java_runtime")

package(default_visibility = ["//visibility:public"])

prebuilt_java_runtime(
    name = "jdk17",
    version = 17,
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
    bootclasspath = [":bootclasspath"],
    java_runtime = ":java_runtime",
    source_version = "17",
    target_version = "17",
)
