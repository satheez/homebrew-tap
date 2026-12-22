cask "leafmark" do
  version "1.0.1"
  sha256 "edcc913090ab849f9ae5c23288aa1acd166895b9cb17f0005bf391afc94a6c4a"

  url "https://github.com/satheez/leafmark/releases/download/v#{version}/Leafmark-#{version}-mac.zip"
  name "Leafmark"
  desc "Markdown viewer and editor with diagrams and maths"
  homepage "https://github.com/satheez/leafmark"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :sonoma"

  app "Leafmark.app"

  zap trash: [
    "~/Library/Application Support/Leafmark",
    "~/Library/Preferences/dev.satheez.leafmark.plist",
    "~/Library/Saved Application State/dev.satheez.leafmark.savedState",
  ]

  caveats <<~EOS
    Leafmark isn't registered with Apple's paid developer program, so the first time you open it
    macOS asks you to confirm. Open System Settings > Privacy & Security and click Open Anyway
    next to Leafmark.
  EOS
end
