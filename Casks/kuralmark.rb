cask "kuralmark" do
  version "0.1.0"
  sha256 "26050324fcd159b8c02c8e413fb1d15a327213405fcb5c843ad327cd4e7ebf49"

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
