# nickaqmal02/tap

Homebrew formulae by nickaqmal02.

## KaizeNotch

A pomodoro timer and habit tracker that lives in your MacBook notch.

```
brew install nickaqmal02/tap/kaizenotch
brew services start kaizenotch
```

Needs macOS 13 or later and Apple's Command Line Tools (`xcode-select --install`). Source: https://github.com/nickaqmal02/ApexAgent

KaizeNotch was called StudyNotch before 0.3.0. If you have `studynotch` installed:

```
brew services stop studynotch
brew update && brew upgrade kaizenotch
brew services start kaizenotch
```
