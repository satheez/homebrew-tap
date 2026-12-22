cask "kuralmark" do
  version "0.2.0"
  sha256 "d9e5f0d84cde3860afd8534bfca93e14331aeca549599254386cf9defc491749"

  url "https://github.com/satheez/kuralmark/releases/download/v#{version}/Kuralmark-#{version}-mac.zip"
  name "Kuralmark"
  desc "Reads Tamil text aloud offline and saves it as MP3 or WAV"
  homepage "https://github.com/satheez/kuralmark"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :sonoma"

  app "Kuralmark.app"

  zap trash: [
    "~/Library/Application Support/Kuralmark",
    "~/Library/Preferences/dev.satheez.kuralmark.plist",
    "~/Library/Saved Application State/dev.satheez.kuralmark.savedState",
  ]

  caveats <<~EOS
    Kuralmark isn't registered with Apple's paid developer program, so the first time you open it
    macOS asks you to confirm. Open System Settings > Privacy & Security and click Open Anyway
    next to Kuralmark.
  EOS
end
