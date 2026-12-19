cask "leafmark" do
  version "1.0.0"
  sha256 "c1f0a727c8c280c3342c9845e6b7681b960830c9c5dcfe0be3c2c9f3030af905"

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
