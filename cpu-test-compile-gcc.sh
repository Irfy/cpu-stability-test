#!/bin/bash

. ~/bin/cpu-test-common

sleep_msg() {
	timeout=$1
	cmd=$2
	echo
	for i in $(seq 0 $timeout); do
		read -t 1 -p $'\r'"Running '$cmd' in $((timeout-$i)) seconds... (Press Enter to start immediately or Ctrl+C to cancel) " input && break
	done
	echo -e                 "\rRunning '$cmd' now...                                                                               "
	echo
}

configured=0
for i in "" {1..1000}; do
	dir=~/sw/gcc-15.2.0/build$i
	[[ -e $dir ]] || break
	if [[ -f $dir/Makefile ]] && ! ls $dir/stage* &>/dev/null; then	# configure was run, but make wasn't, perfect!
		configured=1
		cd $dir
		break
	fi

done

if ((!configured)); then
	settitle "Configuring GCC in: $dir"
	reset
	echo "Preparing a new build of GCC 15.2 in '$dir'."
       	echo "This is needed in order to run 'make' which will demonstrate CPU errors."
	echo "Sometimes, even this phase will fail!"
	sleep_msg 10 ../configure
	mkdir -p $dir
	cd $dir
	if ../configure; then
		:
	else
		settitle "Configuring GCC in [$dir] failed!"
		echo
		echo "Configuration phase failed even before trying to build GCC!"
		exit 1
	fi
fi

result=0
settitle "Building GCC in: $dir"
reset
echo "Now running 'make' to build GCC 15.2 in '$dir'."
echo "If this results in any atypical errors such as:"
echo "- internal compiler error"
echo "- segmentation fault"
echo "that would indicate a CPU problem, given that I have eliminated"
echo "RAM, SSD and dGPU as potential sources of the problem."
sleep_msg 15 make
# if the other script that watches for errors locks our directories
# the build may fail. repeat up to 10 times if such errors are detected.
for i in {1..10}; do
	settitle "Building GCC in [$dir]: Attempt #$i"
	make |& tee make_$i.log
	result=$PIPESTATUS
	# retry make if failed due to move issues
	ack -si 'cannot move.*permission denied' make_$i.log >/dev/null || break
done
check_for_errors

settitle "GCC build in [$dir] finished with exit code: $result"
