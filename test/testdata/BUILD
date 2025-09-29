load("@rules_java//java:defs.bzl", "java_library")
load("//tools/base/bazel:bazel.bzl", "iml_module")

java_library(
    name = "bytecode_java_8",
    srcs = ["Foo.java"],
    javacopts = ["-source 8 -target 8"],
)

java_library(
    name = "bytecode_java_11",
    srcs = ["Foo.java"],
    javacopts = ["-source 11 -target 11"],
)

java_library(
    name = "bytecode_java_17",
    srcs = ["Foo.java"],
    javacopts = ["-source 17 -target 17"],
)

# Java 8 tests

iml_module(
    name = "java_8_only_compile_with_jdk_8__ok",
    srcs = ["jdk_8_only"],
    generate_coverage_baseline = False,
    iml_files = ["test.iml"],
    jvm_target = "8",
    tags = ["manual"],
    test_tags = ["manual"],
    visibility = ["//visibility:public"],
)

# iml_module(
#     name = "java_8_only_compile_with_jdk_11__fail",
#     srcs = ["jdk_8_only"],
#     generate_coverage_baseline = False,
#     iml_files = ["test.iml"],
#     jvm_target = "11",
#     tags = ["manual"],
#     test_tags = ["manual"],
#     visibility = ["//visibility:public"],
# )

# iml_module(
#     name = "java_8_only_compile_with_jdk_17__fail",
#     srcs = ["jdk_8_only"],
#     generate_coverage_baseline = False,
#     iml_files = ["test.iml"],
#     jvm_target = "17",
#     tags = ["manual"],
#     test_tags = ["manual"],
#     visibility = ["//visibility:public"],
# )

iml_module(
    name = "jvm_target_8_with_java_8_deps__ok",
    srcs = ["jdk_8_only"],
    generate_coverage_baseline = False,
    iml_files = ["test.iml"],
    jvm_target = "8",
    tags = ["manual"],
    test_tags = ["manual"],
    visibility = ["//visibility:public"],
    deps = [":bytecode_java_8"],
)

# iml_module(
#     name = "jvm_target_8_with_java_11_deps__fail",
#     srcs = ["jdk_8_only"],
#     generate_coverage_baseline = False,
#     iml_files = ["test.iml"],
#     jvm_target = "8",
#     tags = ["manual"],
#     test_tags = ["manual"],
#     visibility = ["//visibility:public"],
#     deps = [":bytecode_java_11"],
# )

# iml_module(
#     name = "jvm_target_8_with_java_17_deps__fail",
#     srcs = ["jdk_8_only"],
#     generate_coverage_baseline = False,
#     iml_files = ["test.iml"],
#     jvm_target = "8",
#     tags = ["manual"],
#     test_tags = ["manual"],
#     visibility = ["//visibility:public"],
#     deps = [":bytecode_java_17"],
# )

# Java 11 tests

iml_module(
    name = "java_11_only_compile_with_jdk_11__ok",
    srcs = ["jdk_11_only"],
    generate_coverage_baseline = False,
    iml_files = ["test.iml"],
    jvm_target = "11",
    tags = ["manual"],
    test_tags = ["manual"],
    visibility = ["//visibility:public"],
)

# iml_module(
#     name = "java_11_only_compile_with_jdk_17__fail",
#     srcs = ["jdk_11_only"],
#     generate_coverage_baseline = False,
#     iml_files = ["test.iml"],
#     jvm_target = "17",
#     tags = ["manual"],
#     test_tags = ["manual"],
#     visibility = ["//visibility:public"],
# )

iml_module(
    name = "jvm_target_11_with_java_8_11_deps__ok",
    srcs = ["jdk_11_only"],
    generate_coverage_baseline = False,
    iml_files = ["test.iml"],
    jvm_target = "11",
    tags = ["manual"],
    test_tags = ["manual"],
    visibility = ["//visibility:public"],
    deps = [
        ":bytecode_java_11",
        ":bytecode_java_8",
    ],
)

# iml_module(
#     name = "jvm_target_11_with_java_17_deps__fail",
#     srcs = ["jdk_11_only"],
#     generate_coverage_baseline = False,
#     iml_files = ["test.iml"],
#     jvm_target = "11",
#     tags = ["manual"],
#     test_tags = ["manual"],
#     visibility = ["//visibility:public"],
#     deps = [":bytecode_java_17"],
# )

# Java 17 tests

iml_module(
    name = "java_17_only_compile_with_jdk_17__ok",
    srcs = ["jdk_17_only"],
    generate_coverage_baseline = False,
    iml_files = ["test.iml"],
    jvm_target = "17",
    tags = ["manual"],
    test_tags = ["manual"],
    visibility = ["//visibility:public"],
)

iml_module(
    name = "jvm_target_17_with_java_8_11_17_deps__ok",
    srcs = ["jdk_17_only"],
    generate_coverage_baseline = False,
    iml_files = ["test.iml"],
    jvm_target = "17",
    tags = ["manual"],
    test_tags = ["manual"],
    visibility = ["//visibility:public"],
    deps = [
        ":bytecode_java_11",
        ":bytecode_java_17",
        ":bytecode_java_8",
    ],
)
