#!/bin/bash

TEST_DIR="test"

for i in {1..7}
do
    INPUT="$TEST_DIR/example$i.kpl"
    EXPECT="$TEST_DIR/result$i.txt"
    OUTPUT="out$i.txt"

    echo "Running test $i ..."

    ./scanner "$INPUT" > "$OUTPUT"

    if diff -q "$OUTPUT" "$EXPECT" > /dev/null
    then
        echo "✅ Test $i PASS"
    else
        echo "❌ Test $i FAIL"
        echo "--- Diff ---"
        diff "$OUTPUT" "$EXPECT"
        echo "------------"
    fi

done
