This directory contains C/C++ JNI and JVM header files (.h) from OpenJDK 8.

Origin:
  Extracted from the OpenJDK 8 prebuilt distributions formerly located in
  prebuilts/studio/jdk/jdk8/.

Contents:
  - Common headers (classfile_constants.h, jawt.h, jdwpTransport.h, jni.h,
    jvmti.h, jvmticmlr.h) shared across host platforms.
  - Platform-specific machine-dependent subdirectories:
      * darwin/  (macOS-specific headers: jawt_md.h, jni_md.h)
      * linux/   (Linux-specific headers: jawt_md.h, jni_md.h)
      * win32/   (Windows-specific headers: jawt_md.h, jni_md.h, and AccessBridge headers under win32/bridge/)

License:
  GNU General Public License Version 2 with the "Classpath" Exception (GPLv2+CPE).
  See the accompanying LICENSE file in this directory.
