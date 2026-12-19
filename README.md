# Satheez's Homebrew tap

Homebrew casks for my free, open-source Mac apps.

## Pdfmark

Every PDF tool. Free. Offline. No uploads. ([source](https://github.com/satheez/pdfmark))

```sh
brew install --cask satheez/tap/pdfmark
```

Naming the cask in full like this tells Homebrew to trust just this cask from the tap.

The apps aren't registered with Apple's paid developer program, so the first time you open one,
macOS asks you to confirm: open **System Settings > Privacy & Security** and click **Open Anyway**.

To update: `brew upgrade --cask pdfmark`. To remove: `brew uninstall --cask pdfmark`.
