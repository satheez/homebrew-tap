cask "reelmark" do
  version "1.0.1"
  sha256 "8ef2e51e65b314e5c7ac869bc3bc75f44d1f9b3ed2c44721abfc87a915663326"

  url "https://github.com/satheez/reelmark/releases/download/v#{version}/Reelmark-#{version}-mac.zip"
  name "Reelmark"
  desc "Screen recorder for the whole screen, one window or an area"
  homepage "https://github.com/satheez/reelmark"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :tahoe"

  app "Reelmark.app"

  zap trash: [
    "~/Library/Preferences/dev.satheez.reelmark.plist",
    "~/Library/Saved Application State/dev.satheez.reelmark.savedState",
  ]

  caveats <<~EOS
    Reelmark isn't registered with Apple's paid developer program, so the first time you open it
    macOS asks you to confirm. Open System Settings > Privacy & Security and click Open Anyway
    next to Reelmark.
  EOS
end
