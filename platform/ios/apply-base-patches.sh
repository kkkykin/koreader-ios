#!/bin/bash
# Register iOS dependency patches without requiring unpublished submodule commits.
set -euo pipefail

repo_root="$(cd "$(dirname "$0")/../.." && pwd)"
base_dir="${1:-${repo_root}/base}"
registration_patch="${repo_root}/platform/ios/patches/base-tesseract-ios12.patch"

if git -C "${base_dir}" apply --reverse --check "${registration_patch}" >/dev/null 2>&1; then
    exit 0
fi
git -C "${base_dir}" apply --check "${registration_patch}"
git -C "${base_dir}" apply "${registration_patch}"
