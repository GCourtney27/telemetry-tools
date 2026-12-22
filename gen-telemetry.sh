#!/usr/bin/env bash
# gen-telemetry.sh: prints fake test-stand telemetry to stdout
RANDOM=42	# fixed seed so your data matches the expected answers

stands=(TS-1 TS-2 TS-3 TS-4)
sensors=(pressure temperature vibration)

for i in $(seq 1 1000); do
	stand=${stands[RANDOM % ${#stands[@]}]}
	sensor=${sensors[RANDOM % ${#sensors[@]}]}
	value=$((RANDOM % 1000))
	roll=$((RANDOM % 100))

	if	((roll < 3 )); then status=ERROR
	elif	((roll < 12)); then status=WARN
	else			status=OK
	fi

	ts=$(date -u -d"2026-12-01 00:00 UTC + $i minutes" +%Y-%m-%dT%H:%M:%SZ)
	echo "$ts stand=$stand sensor=$sensor value=$value status=$status"
done
