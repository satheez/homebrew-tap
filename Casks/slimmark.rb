cask "slimmark" do
  version "0.1.0"
  sha256 "d384d923864fbc4c0a5a6ad020781c06e48c0944950d9c44789e3435bff00732"

  url "https://github.com/satheez/slimmark/releases/download/v#{version}/Slimmark-#{version}-mac.zip"
  name "Slimmark"
  desc "Offline image compressor for JPEG, PNG, WebP and AVIF"
  homepage "https://github.com/satheez/slimmark"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :sonoma"

  app "Slimmark.app"

  zap trash: [
    "~/Library/Preferences/dev.satheez.slimmark.plist",
    "~/Library/Saved Application State/dev.satheez.slimmark.savedState",
  ]

  caveats <<~EOS
    Slimmark isn't registered with Apple's paid developer program, so the first time you open it
    macOS asks you to confirm. Open System Settings > Privacy & Security and click Open Anyway
    next to Slimmark.
  EOS
end
