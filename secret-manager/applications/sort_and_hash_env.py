#!/usr/bin/env python3
import json
import hashlib
import sys
import os
from collections import OrderedDict

def main():
    if len(sys.argv) != 2:
        print(f"Usage: {sys.argv[0]} <input-json-file>")
        sys.exit(1)

    input_file = sys.argv[1]
    if not os.path.isfile(input_file):
        print(f"Error: File '{input_file}' does not exist.")
        sys.exit(1)

    # Read and sort JSON
    with open(input_file, 'r') as f:
        data = json.load(f)

    sorted_data = OrderedDict(sorted(data.items()))

    # Output sorted JSON (pretty-printed)
    base, ext = os.path.splitext(input_file)
    output_file = f"{base}.sorted{ext}"
    with open(output_file, 'w') as f:
        json.dump(sorted_data, f, indent=4)
    print(f"Sorted JSON saved to {output_file}")

    # Get canonical string for hashing
    canonical = json.dumps(sorted_data, separators=(',', ':'), ensure_ascii=False)
    sha256_hash = hashlib.sha256(canonical.encode('utf-8')).hexdigest()

    print(f"SHA-256 hash of sorted JSON: {sha256_hash}")

if __name__ == "__main__":
    main()