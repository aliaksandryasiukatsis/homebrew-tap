# Homebrew Tap

Official Homebrew Cask tap for native, local-first macOS apps built in Swift (Apple Silicon).

## Install any app in one command

```sh
brew tap aliaksandryasiukatsis/tap
```

| Cask | App | Description | Install |
| --- | --- | --- | --- |
| `purrcore` | [PurrCore](https://github.com/aliaksandryasiukatsis/purrcore) | Menu bar CPU, RAM & per-core monitor with a running cat (0 idle wakeups) | `brew install --cask aliaksandryasiukatsis/tap/purrcore` |
| `cadence` | [Cadence](https://github.com/aliaksandryasiukatsis/cadence-macos) | Fast native Apple Music menu bar controller with lyrics & favorites | `brew install --cask aliaksandryasiukatsis/tap/cadence` |

> [!NOTE]
> **First launch on macOS (not Apple-notarized):** Releases are ad-hoc signed, so macOS Gatekeeper will show *"Apple could not verify `<App>` is free of malware"* on first launch. To open once:
> - **Without Terminal:** click **Done** (not *Move to Trash*), open **System Settings → Privacy & Security**, scroll down to **Security**, and click **Open Anyway**.
> - **Or via Terminal:** `xattr -dr com.apple.quarantine "/Applications/<AppName>.app"`

## License

MIT. See [LICENSE](LICENSE).
