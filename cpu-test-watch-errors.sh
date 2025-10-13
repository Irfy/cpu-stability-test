#!/bin/bash -eu

. ~/bin/cpu-test-common

strip_color() { sed -r 's/\x1B\[[0-9;]*[a-zA-Z]//g'; }

sleep=10
dirlast=unknown
nerrorslast=0
while :; do
	dir=$(ls -dt ~/sw/gcc-15.2.0/build* 2> /dev/null | head -1) ||:
	[[ $dirlast = $dir ]] || settitle "Watching for errors in [$dir]..."

	errors=
	nerrors=0
	if [[ -n $dir && -d $dir ]]; then
		echo -ne '@'
		errors=$(ack_errors "$dir") ||:
		echo -ne '\b.'
		nerrors=$(echo -n "$errors" | strip_color | ack '^\d' | wc -l)
	fi

	# Clear the screen only if something changed (dir or # of errors)
	# Without a clear after a change, the output becomes garbled.
	if [[ $dirlast = $dir && $nerrors = $nerrorslast ]]; then
		: # do nothing, just fall through to sleep
	else
		dirlast=$dir
		nerrorslast=$nerrors

		settitle "Watching for errors in [$dir]: $nerrorslast error(s) found"

		clear

		echo "Searching every ${sleep}s for errors in the latest build tree [${dir:-"(no build found)"}]."
		if ((nerrors)); then
			echo
			echo "$errors"
			error_desc
		fi

		echo
		echo "(@=searching .=searched, no new errors)"
	fi

	sleep $sleep
done
