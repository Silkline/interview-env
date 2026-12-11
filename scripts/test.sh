#!/usr/bin/env bash
# Run one starter's tests, or all of them.
#
# Usage: scripts/test.sh <language|all>
#   language: typescript | python | go | java | kotlin | csharp | rust | ruby | cpp

set -euo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
LANGS=(typescript python go java kotlin csharp rust ruby cpp)

run_typescript() { cd "$ROOT/starters/typescript" && { [ -d node_modules ] || npm ci --no-audit --no-fund; } && npm test; }
run_python()     { cd "$ROOT/starters/python" && uv run pytest -v; }
run_go()         { cd "$ROOT/starters/go" && go test -v ./...; }
run_java()       { cd "$ROOT/starters/java" && ./mvnw -q test; }
run_kotlin()     { cd "$ROOT/starters/kotlin" && ./gradlew test --console=plain; }
run_csharp()     { cd "$ROOT/starters/csharp" && dotnet test; }
run_rust()       { cd "$ROOT/starters/rust" && cargo test; }
run_ruby()       { cd "$ROOT/starters/ruby" && bundle exec ruby -Ilib -e 'Dir["test/**/*_test.rb"].each { |f| require File.expand_path(f) }'; }
run_cpp()        { cd "$ROOT/starters/cpp" && make test; }

usage() { echo "Usage: $0 <${LANGS[*]// /|}|all>"; exit 1; }

target="${1:-}"
case "$target" in
  all)
    failed=()
    for lang in "${LANGS[@]}"; do
      echo "========== $lang =========="
      ( "run_$lang" ) || failed+=("$lang")
      echo
    done
    if [ ${#failed[@]} -gt 0 ]; then
      echo "Failed: ${failed[*]}"
      exit 1
    fi
    echo "All starters passed."
    ;;
  typescript|python|go|java|kotlin|csharp|rust|ruby|cpp) "run_$target" ;;
  *) usage ;;
esac
