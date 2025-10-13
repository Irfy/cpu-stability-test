#!/bin/bash -eu

. ~/bin/cpu-test-common

cd ~/sw/gcc-*/
rm -rf build* # dangerous, but relies on `set -e` option from `bash -eu` shebang to fail if the `cd ...` above fails
mkdir build
cd build
../configure && echo -e "\nSystem prepared!" || echo -e "\nConfigure failed"

check_for_errors
