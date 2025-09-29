Test different compile toolchain sets with --//prebuilts/studio/jdk:java_compile_toolchain_set flag
e.g.
bazel test --//prebuilts/studio/jdk:java_compile_toolchain_set=native //prebuilts/studio/jdk/test:java_8_only_with_java_17_deps
bazel test --//prebuilts/studio/jdk:java_compile_toolchain_set=jdk17 //prebuilts/studio/jdk/test:java_8_only_with_java_17_deps
bazel test --//prebuilts/studio/jdk:java_compile_toolchain_set=jdk21 //prebuilts/studio/jdk/test:java_8_only_with_java_17_deps

All Expected to Pass

bazel test --keep_going --//prebuilts/studio/jdk:java_compile_toolchain_set=jdk17 -- \
//prebuilts/studio/jdk/test:java_8_only_compile_with_jdk_8 \
//prebuilts/studio/jdk/test:jvm_target_8_with_java_8_deps \
//prebuilts/studio/jdk/test:java_11_only_compile_with_jdk_11 \
//prebuilts/studio/jdk/test:jvm_target_11_with_java_8_11_deps \
//prebuilts/studio/jdk/test:java_17_only_compile_with_jdk_17 \
//prebuilts/studio/jdk/test:jvm_target_17_with_java_8_11_17_deps

All Expected to Fail

bazel test --keep_going --//prebuilts/studio/jdk:java_compile_toolchain_set=jdk17 -- \
//prebuilts/studio/jdk/test:java_8_only_compile_with_jdk_11 \
//prebuilts/studio/jdk/test:java_8_only_compile_with_jdk_17 \
//prebuilts/studio/jdk/test:jvm_target_8_with_java_11_deps \
//prebuilts/studio/jdk/test:jvm_target_8_with_java_17_deps \
//prebuilts/studio/jdk/test:java_11_only_compile_with_jdk_17 \
//prebuilts/studio/jdk/test:jvm_target_11_with_java_17_deps