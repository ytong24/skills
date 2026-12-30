#!/bin/sh
# Check the proofs, then run the inputs. Needs Lean (elan).
cd "$(dirname "$0")" || exit 1
mkdir -p build
lean -o build/Queue.olean Queue.lean && echo "proofs: accepted" || exit 1
grep -q sorry Queue.lean && echo "proofs: there is a sorry"
LEAN_PATH=build lean --run Main.lean ../inputs/inputs.txt
