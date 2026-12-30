# ecoopnet Homebrew tap

## lmsdeck

[lmsdeck](https://github.com/ecoopnet/lmsdeck) is a terminal dashboard for LM Studio. This tap provides native binaries for macOS and Linux on ARM64 and x86-64.

![lmsdeck dashboard with a sample catalog and two active models](https://raw.githubusercontent.com/ecoopnet/lmsdeck/v0.3.0/docs/media/dashboard-en.png)

```sh
brew install ecoopnet/tap/lmsdeck
lmsdeck --version
lmsdeck --doctor
```

On Linux, check the [Homebrew prerequisites](https://docs.brew.sh/Homebrew-on-Linux#requirements). For a minimal system, you can also use a standalone binary or Debian package from the [release downloads](https://github.com/ecoopnet/lmsdeck/releases/latest).

To upgrade an existing installation, run `brew update` followed by `brew upgrade ecoopnet/tap/lmsdeck`.

- **On the model host**, run `lmsdeck` with LM Studio or llmster and its `lms` CLI.
- **From an API client**, use `lmsdeck --api https://studio.example.org` with your own server address. The client needs no local LM Studio installation.
- **Over SSH**, install lmsdeck on both machines and use `lmsdeck --ssh studio` with your SSH host alias.

lmsdeck follows the terminal locale and falls back to English. Press **?** for shortcuts or **L** to switch languages. Use `lmsdeck --lang ja` for Japanese.

### Find, remove and restore models

Press **n** to browse GGUF models on Hugging Face. Press **d** to review the selected model and choose whether to unload it. Move it to Trash, then press **z** in the same session to restore its files and optionally reload it. Permanent deletion uses a separate confirmation and cannot be undone. With **--ssh**, update lmsdeck on the model host.

![Unloading a sample model, moving it to Trash and restoring its settings](https://raw.githubusercontent.com/ecoopnet/lmsdeck/v0.3.0/docs/media/lmsdeck-en.gif)

[Watch the MP4](https://github.com/ecoopnet/lmsdeck/releases/download/v0.3.0/lmsdeck-0.3.0-demo-en.mp4) · [日本語のデモ](https://github.com/ecoopnet/lmsdeck/blob/v0.3.0/README.ja.md#操作デモ)

[Usage and compatibility](https://github.com/ecoopnet/lmsdeck#choose-a-connection) · [日本語ガイド](https://github.com/ecoopnet/lmsdeck/blob/main/README.ja.md) · [All downloads including Windows](https://github.com/ecoopnet/lmsdeck/releases)
