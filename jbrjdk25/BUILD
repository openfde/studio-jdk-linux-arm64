# Copyright 2026 The Bazel Authors. All rights reserved.
#
# Licensed under the Apache License, Version 2.0 (the "License");
# you may not use this file except in compliance with the License.
# You may obtain a copy of the License at
#
#    http://www.apache.org/licenses/LICENSE-2.0
#
# Unless required by applicable law or agreed to in writing, software
# distributed under the License is distributed on an "AS IS" BASIS,
# WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
# See the License for the specific language governing permissions and
# limitations under the License.

load("//tools/adt/idea/studio:studio.bzl", "studio_data")

studio_data(
    name = "bundle",
    files_linux = glob(["linux/**"]),
    files_mac_arm = glob(["mac-arm64/**"]),
    mappings = {
        "prebuilts/studio/jdk/jbrjdk25/linux/": "",
        "prebuilts/studio/jdk/jbrjdk25/mac-arm64/": "",
    },
    visibility = ["//tools/vendor/google/aswb:__pkg__"],
)

# This file group contains a single file: the platform-specific path to the JDK root directory.
# However, it also attaches the corresponding JDK contents as runfiles, making it suitable
# for use in the 'tools' attribute of a genrule (for example).
filegroup(
    name = "root",
    srcs = select({
        ":linux_arm64": ["linux-arm64"],
        "@platforms//os:linux": ["linux"],
        "@platforms//os:windows": ["win"],
        "//tools/base/bazel/platforms:macos-arm64": ["mac-arm64/Contents/Home"],
        "//tools/base/bazel/platforms:macos-x86_64": ["mac/Contents/Home"],
    }),
    data = select({
        ":linux_arm64": glob(["linux-arm64/**"]),
        "@platforms//os:linux": glob(["linux/**"]),
        "@platforms//os:windows": glob(["win/**"]),
        "//tools/base/bazel/platforms:macos-arm64": glob(["mac-arm64/**"]),
        "//tools/base/bazel/platforms:macos-x86_64": glob(["mac/**"]),
    }),
    visibility = ["//visibility:public"],
)

config_setting(
    name = "linux_arm64",
    constraint_values = [
        "@platforms//os:linux",
        "@platforms//cpu:aarch64",
    ],
)
