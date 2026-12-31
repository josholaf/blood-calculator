# Blood Calculator

A small native desktop calculator written in [Blood](https://github.com/anomalyco/blood).

- Expression parser (`engine.blood`) with `+ - * /`, parentheses, unary minus, and clear errors for bad input / divide-by-zero
- Dark UI built with the first-party `ui` package (`main.blood`)
- Windows build via `build.bat` or GitHub Actions

## Requirements (local Windows)

- 64-bit Windows 10/11 (x86-64)
- [Blood](https://github.com/anomalyco/blood) (experimental Windows toolchain)
- LLVM (Clang 16+) and Visual Studio C++ Build Tools / Windows SDK so `lld-link` can produce an `.exe`

See the [Windows bootstrap guide](https://github.com/anomalyco/blood/blob/dev/docs/windows-bootstrap.md).

## Build locally

```bat
blood pkg lock
blood build -o Calculator.exe
```

Or double-click `build.bat`.

## CI: Windows `.exe` artifact

Push to `main` (or open a PR) runs `.github/workflows/build-windows.yml`.

1. Installs Blood on `windows-latest`
2. Installs LLVM + MSVC build tools if needed
3. Locks packages, runs tests, builds `Calculator.exe`
4. Uploads **Calculator.exe** as a workflow artifact (download from the Actions run)

Blood on Windows is still experimental; if the workflow fails, open the run log and share the error.

## Layout

| File | Role |
|------|------|
| `package.blood` | Package manifest (`ui` dep) |
| `main.blood` | Window, keypad, state |
| `engine.blood` | Parser / evaluator |
| `build.bat` | Local one-click build + run |
