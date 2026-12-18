This directory contains C/C++ JNI and JVM header files (.h) from JDK 11
(JetBrains Runtime 11.0.15).

Origin:
  Copied from include/ of the JDK 11 prebuilt distributions in
  prebuilts/studio/jdk/jdk11/. The common headers are identical on all host
  platforms, and so are the macOS x64 and arm64 headers.

Layout:
  include/ keeps the JDK directory layout, so native builds that expect
  JAVA_HOME/include (e.g. tools/idea/native CMake projects) can point
  JAVA_HOME or JDK_PATH at this directory:
    * include/        common headers (classfile_constants.h, jawt.h,
                      jdwpTransport.h, jni.h, jvmti.h, jvmticmlr.h)
    * include/darwin/ macOS-specific headers (jawt_md.h, jni_md.h)
    * include/linux/  Linux-specific headers (jawt_md.h, jni_md.h)
    * include/win32/  Windows-specific headers (jawt_md.h, jni_md.h, and
                      AccessBridge headers under win32/bridge/)

License:
  GNU General Public License Version 2 with the "Classpath" Exception (GPLv2+CPE).
  See the accompanying LICENSE, ASSEMBLY_EXCEPTION and ADDITIONAL_LICENSE_INFO
  files in this directory.
