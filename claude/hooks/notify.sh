#!/bin/bash
bel=$(printf '\007')
jq -nc --arg seq "$bel" '{terminalSequence: $seq}'
