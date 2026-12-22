#!/bin/bash

set -euo pipefail

if [[ $# -ne 1 ]]; then
	echo "Usage: $0 <Chinese_word>"
	exit 1
fi
for tool in hanconv sdcv; do
	command -v "$tool" >/dev/null || {
		echo "Missing dependency: $tool" >&2
		exit 127
	}
done

word="$1"

sc_word=$(hanconv t2s "$word")
sdcv -0 -1 --color --use-dict HanYuDaCiDian -n "$sc_word"

tc_word=$(hanconv s2t "$word")
sdcv -0 -1 --color --use-dict HanYuDaCiDian -n "$tc_word"
