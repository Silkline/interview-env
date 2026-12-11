# Silkline interview environment

A ready-to-code workspace in your browser. Every language below is already installed, so there is nothing to set up.

> [!WARNING]
> **For short, supervised Silkline interviews only. Use it only in a GitHub Codespace, then delete the Codespace.**
>
> To keep the interview friction-free, this Codespace is set so that **anyone with your Live Share link can join
> without your approval and run commands** in it. So:
>
> - Send the link only to your interviewer, and stop sharing when the interview ends.
> - Don't add secrets or sign in to other services inside this Codespace.
> - Don't copy these settings into your own projects.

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

Click **Live Share** in the status bar at the bottom, sign in with GitHub, and send your interviewer the link. They join without you approving anything, and can run the **Run tests** task themselves.

If your interviewer wants to type in your terminal, click **Make read/write** on the shared-terminal notification. Click **Stop** in the Live Share panel when the interview ends.

## Good to know

- Files save automatically.
- If you step away, the codespace stops after 30 minutes idle. Your files are kept; reopen it from https://github.com/codespaces.
- Delete the codespace at https://github.com/codespaces when you are done.
