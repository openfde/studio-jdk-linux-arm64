load("@rules_cc//cc:defs.bzl", "cc_library")

package(default_visibility = ["//visibility:public"])

COMMON_HDRS = [
    "jdk8/classfile_constants.h",
    "jdk8/jawt.h",
    "jdk8/jdwpTransport.h",
    "jdk8/jni.h",
    "jdk8/jvmti.h",
    "jdk8/jvmticmlr.h",
]

cc_library(
    name = "jni_headers",
    srcs = [],
    hdrs = select({
        "@platforms//os:macos": COMMON_HDRS + [
            "jdk8/darwin/jawt_md.h",
            "jdk8/darwin/jni_md.h",
        ],
        "@platforms//os:windows": COMMON_HDRS + [
            "jdk8/win32/bridge/AccessBridgeCallbacks.h",
            "jdk8/win32/bridge/AccessBridgeCalls.c",
            "jdk8/win32/bridge/AccessBridgeCalls.h",
            "jdk8/win32/bridge/AccessBridgePackages.h",
            "jdk8/win32/jawt_md.h",
            "jdk8/win32/jni_md.h",
        ],
        "@platforms//os:android": [
            "android/jvmti.h",
        ],
        "@platforms//os:linux": COMMON_HDRS + [
            "jdk8/linux/jawt_md.h",
            "jdk8/linux/jni_md.h",
        ],
    }),
    includes = select({
        "@platforms//os:macos": [
            "jdk8",
            "jdk8/darwin",
        ],
        "@platforms//os:windows": [
            "jdk8",
            "jdk8/win32",
            "jdk8/win32/bridge",
        ],
        "@platforms//os:android": [
            "android",
        ],
        "@platforms//os:linux": [
            "jdk8",
            "jdk8/linux",
        ],
    }),
)
