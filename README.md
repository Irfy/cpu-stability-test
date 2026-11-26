# Instructions for detecting probable hardware issues by compiling GCC on Windows

- Download and install Cygwin (https://www.cygwin.com/install.html) into `C:\cygwin`
  - The defaut is `C:\cygwin64`, if you keep that path, you will need to update the Windows shortcuts
  - Select additional packages for installation: gcc-g++, make, diffutils, bison, flex, tar, gzip, bzip2, xz and wget
- Extract the scripts from this repository to `~/bin` (create this directory if needed)
- Download the latest gcc tarball (https://ftp.fu-berlin.de/unix/languages/gcc/releases/gcc-15.2.0/)
- Extract the gcc tarball to `~/sw/`
  - `tar -C ~/sw -xaf gcc-15.2.0.tar.gz`
  - This will create the subdirectory `~/sw/gcc-15.2.0` automatically, no need to create it yourself
- Run the `contrib/download_prerequisites` script from the `~/sw/gcc-15.2.0` directory
- Run the `~/bin/cpu-test-prepare.sh` script
  - This deletes all earlier builds and creates a fresh build dir `~/sw/gcc-15.2.0/build`
- Run the `~/bin/cpu-test-compile-gcc.sh` script
  - Alternatively run the Windows Shortcut 'Compile GCC' from this repository.
- Run the `~/bin/cpu-test-watch-errors.sh` script
  - Alternatively run the Windows Shortcut 'Watch for Errors'.

There should be no Internal Compiler Errors, Segmentation Faults, or other abnormal failures.
If there are, that is most likely due to a hardware issue, like faulty memory or CPU.

These instructions are for Windows, but work exactly the same on Unix/Linux systems, minus the Cygwin part.
