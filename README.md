# Homebrew tap for Ur

Install the [Ur compiler](https://github.com/dek1billiontoken/ur) on macOS or Linux (ARM64 or x86-64).

```sh
brew install dek1billiontoken/tap/ur-lang
ur --version
ur init demo
cd demo
ur check
ur run
```

Native builds and tests require a C compiler. Install Xcode Command Line Tools on macOS or GCC on Linux.

```sh
brew update
brew upgrade ur-lang
```
