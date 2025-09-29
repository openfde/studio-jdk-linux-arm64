# Java Toolchain Bootclasspath

`bootclasspath` rule as it was in Bazel 6.x

By default Bazel uses `--bootclasspath` bazed on current java runtime.

Such default don't works well when Studio java versions being updated: e.g. for JBR21 update for 2023.3 and 2024.1 releazes we want to target java 17, but have an option to run Studio and test using java 21.
So with default behavior Bazel would be using JDK17 for compile with `--bootclasspath` extracted from JDK21 (runtime JDK). But java code is not always able to compile against newer sdk. E.g. in b/319126112 compiling protobuf fails with `ListAdapter is not abstract and does not override abstract method reversed() in SequencedCollection`

To get behavior we want for Studio build, we extract bootclasspath for each java runtime version, and use it together with `-source` `-target` options.


# Bazel 7.x
Bazel 7 intruduced new java toolchain type `bootstrap_runtime_toolchain_type` and have bootclasspath rule to always extracted from that toolchain. But for Android Studio we want to have several different bootclasspath jars[^1], so we extract `bootclasspath` rule as it was in Bazel 6

[^1]: `studio-main` code targets at least 3 different runtimes:
 - java 8 for Android agents
 - java 11 for Gradle agents
 - java 17/21 for running Studio itself

To compile for differen targets we use `-source` `-target` and `--bootclasspath` options and latest JDK.
This provides good enought compatibility checks.


## Potential Improvements

Only using `-source` `-target` and `--bootclasspath` leave a way to more "modern" code to sneak in via precompiled jars in dependencides (javac don't checks that java lang level in classpath compatible with `-target`). This could be solved with adding additional checks to existing rules, or by using JDK8 direcly, instead of `-source 8` `-target 8` and `--bootclasspath 8` and JDK17.

But using older JDK have own issues as there could be bugs, it no longer receive updates, and we no longer could re-build it.

Currently there is no strong case for adding extra validation, so we will stick with `--bootclasspath` approach.


# See also:
* b/319126112
* https://github.com/bazelbuild/rules_java/commit/ea0bd911702b75ea940886d278731092f8e227c3
* https://github.com/bazelbuild/rules_java/blob/b48324c36309346df5322bf825c53bbec6ce8de6/toolchains/default_java_toolchain.bzl#L248
* https://github.com/bazelbuild/rules_java/blob/b48324c36309346df5322bf825c53bbec6ce8de6/toolchains/default_java_toolchain.bzl#L89
* https://github.com/bazelbuild/rules_java/blob/b48324c36309346df5322bf825c53bbec6ce8de6/toolchains/BUILD#L253
* https://github.com/bazelbuild/rules_java/blob/master/toolchains/DumpPlatformClassPath.java


# Commands useful for for debugging java toolchain issues

`bazel build  --verbose_failures --subcommands=pretty_print  --toolchain_resolution_debug=java /...`
`bazel query //prebuilts/studio/jdk/jdk17:java17_compile_toolchain  --output=build`
