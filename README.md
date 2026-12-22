# Satheez's Homebrew tap

Homebrew casks for my free, open-source Mac apps.

| App | What it does | Install |
| --- | --- | --- |
| [Fetchmark](https://github.com/satheez/fetchmark) | Save videos and audio from YouTube and other sites | `brew install --cask satheez/tap/fetchmark` |
| [Idlemark](https://github.com/satheez/idlemark) | See what is using your Mac's memory and storage, and get it back | `brew install --cask satheez/tap/idlemark` |
| [Kuralmark](https://github.com/satheez/kuralmark) | Hear Tamil text read aloud, and save it as MP3 or WAV | `brew install --cask satheez/tap/kuralmark` |
| [Leafmark](https://github.com/satheez/leafmark) | Markdown viewer and editor with diagrams and maths | `brew install --cask satheez/tap/leafmark` |
| [Olaimark](https://github.com/satheez/olaimark) | Encrypted notes in English and Tamil | `brew install --cask satheez/tap/olaimark` |
| [Pdfmark](https://github.com/satheez/pdfmark) | Every PDF tool. Free. Offline. No uploads. | `brew install --cask satheez/tap/pdfmark` |
| [Pixmark](https://github.com/satheez/pixmark) | Screenshots with arrows, text, blur and numbered steps | `brew install --cask satheez/tap/pixmark` |
| [Reelmark](https://github.com/satheez/reelmark) | Free, simple screen recorder (macOS 26 or later) | `brew install --cask satheez/tap/reelmark` |
| [Sangamark](https://github.com/satheez/sangamark) | Write Markdown documents with your team, on your own server | `brew install --cask satheez/tap/sangamark` |
| [Slimmark](https://github.com/satheez/slimmark) | Make images smaller, offline | `brew install --cask satheez/tap/slimmark` |
| [Solmark](https://github.com/satheez/solmark) | Tamil spell check for every Mac app | `brew install --cask satheez/tap/solmark` |
| [Viralmark](https://github.com/satheez/viralmark) | Word suggestions and autocorrect in English and Tamil | `brew install --cask satheez/tap/viralmark` |

Naming the cask in full like this tells Homebrew to trust just that cask from the tap.

The apps aren't registered with Apple's paid developer program, so the first time you open one,
macOS asks you to confirm: open **System Settings > Privacy & Security** and click **Open Anyway**.

Solmark and Viralmark need one more step after that: open the app and press the install button on
its **Set Up** page.

Every cask follows its app's latest release on GitHub: the tap checks for new releases every few
hours and updates itself, so `brew update && brew upgrade --cask <name>` always gets the newest version,
for example `brew upgrade --cask pdfmark`.
To remove it: `brew uninstall --cask <name>`.
