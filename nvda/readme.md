# NVDA Controller Client

This client API allows an application to communicate with NVDA, in order to do such things as speak text or braille a message.

Release download page: https://download.nvaccess.org/releases/

After added new release files, change symlimk destination with e.g `ln -sfn 2026.1.1 stable`

* -s: Creates a symbolic link instead of a hard link.
* -f: Forces the operation by removing the existing destination file or symlink first.
* -n (or --no-dereference): Treats the existing symlink as a normal file if it points to a directory.


Client is incorporated into JDK build with `--with-nvdacontrollerclient="$top/prebuilts/jdk/studio/nvda/stable"`