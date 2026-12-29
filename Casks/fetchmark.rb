cask "fetchmark" do
  version "0.2.0"
  sha256 "8f88664f089a84f2bc54b160cab89b2cce2f1f1eae08be6411a3a0d9d3284f85"

  url "https://github.com/satheez/fetchmark/releases/download/v#{version}/Fetchmark-#{version}-mac.zip"
  name "Fetchmark"
  desc "Saves videos and audio from YouTube and other sites"
  homepage "https://satheez.dev/apps/fetchmark/"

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
