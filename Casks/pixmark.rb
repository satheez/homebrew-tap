cask "pixmark" do
  version "1.0.0"
  sha256 "47ea6f83ef508e3cadcb88ce86cb6a7837ea68621b12ad9f3940223746c25f59"

  url "https://github.com/satheez/pixmark/releases/download/v#{version}/Pixmark-#{version}-mac.zip"
  name "Pixmark"
  desc "Screenshot tool with arrows, text, blur and numbered steps"
  homepage "https://github.com/satheez/pixmark"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :ventura"

  app "Pixmark.app"

  zap trash: [
    "~/Library/Application Support/Pixmark",
    "~/Library/Preferences/dev.satheez.pixmark.plist",
    "~/Library/Saved Application State/dev.satheez.pixmark.savedState",
  ]

  caveats <<~EOS
    Pixmark isn't registered with Apple's paid developer program, so the first time you open it
    macOS asks you to confirm. Open System Settings > Privacy & Security and click Open Anyway
    next to Pixmark.
  EOS
end
