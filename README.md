# Silkline interview environment

A ready-to-code workspace in your browser. Every language below is already installed, so there is nothing to set up.

## Start

1. Open **https://codespaces.new/silkline/interview-env** and click **Create codespace**. You need a free GitHub account. Codespaces' free monthly allowance covers the interview.
2. Wait for VS Code to load in your browser (usually under a minute).
3. Pick a language folder under `starters/`. Each one has a small function and a passing test. Replace them with your own code.

## Run tests

- **Terminal → Run Task… → Run tests**, then choose your language. Or:
- In the terminal: `scripts/test.sh <language>`

| Language | Folder | Test command (inside the folder) |
|---|---|---|
| TypeScript | `starters/typescript` | `npm test` |
| Python | `starters/python` | `uv run pytest` |
| Go | `starters/go` | `go test ./...` |
| Java | `starters/java` | `./mvnw test` |
| Kotlin | `starters/kotlin` | `./gradlew test` |
| C# | `starters/csharp` | `dotnet test` |
| Rust | `starters/rust` | `cargo test` |
| Ruby | `starters/ruby` | `bundle exec ruby -Ilib test/solution_test.rb` |
| C++ | `starters/cpp` | `make test` |

Pulumi CLI is installed too.

## Share with your interviewer (if asked)

Click **Live Share** in the status bar at the bottom, sign in with GitHub, and send your interviewer the link. Choose **read-only** if you only want them to watch.

## Good to know

- Files save automatically.
- If you step away, the codespace stops after 30 minutes idle. Your files are kept; reopen it from https://github.com/codespaces.
- Delete the codespace at https://github.com/codespaces when you are done.
