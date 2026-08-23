#!/usr/bin/env bash
set -euo pipefail

hf download "v1jbi2/echo-1.3b" --repo-type model --local-dir "echo-1.3b"
