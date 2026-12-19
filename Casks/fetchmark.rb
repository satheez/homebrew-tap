cask "fetchmark" do
  version "0.1.0"
  sha256 "10ef922321c7c17bfd7e5c33a4b8c29a83fb83785d9ddcd5531bad57fd0a97cc"

  url "https://github.com/satheez/fetchmark/releases/download/v#{version}/Fetchmark-#{version}-mac.zip"
  name "Fetchmark"
  desc "Saves videos and audio from YouTube and other sites"
  homepage "https://github.com/satheez/fetchmark"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :sonoma"

  app "Fetchmark.app"

  zap trash: [
    "~/Library/Application Support/Fetchmark",
    "~/Library/Preferences/dev.satheez.fetchmark.plist",
    "~/Library/Saved Application State/dev.satheez.fetchmark.savedState",
  ]

  caveats <<~EOS
    Fetchmark isn't registered with Apple's paid developer program, so the first time you open it
    macOS asks you to confirm. Open System Settings > Privacy & Security and click Open Anyway
    next to Fetchmark.

    On first launch Fetchmark downloads its download engine (yt-dlp, FFmpeg and Deno, about 120 MB).
  EOS
end
