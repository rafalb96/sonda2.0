#!/usr/bin/env bash
set -euo pipefail
LOGS_DIR="{{ zeek_logs_path }}"
mkdir -p "$LOGS_DIR"
cd "$LOGS_DIR"
exec zeek -C -i {{ span_iface }} LogAscii::use_json=T local
