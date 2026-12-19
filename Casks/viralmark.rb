cask "viralmark" do
  version "0.1.0"
  sha256 "285c284e5cdacfc3a67dd2f77a38b344d92522ccfff1cad8c44e0b9099901d39"

  url "https://github.com/satheez/viralmark/releases/download/v#{version}/Viralmark-#{version}-mac.zip"
  name "Viralmark"
  desc "Word suggestions and autocorrect for English and Tamil typing"
  homepage "https://github.com/satheez/viralmark"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :sonoma"

  app "Viralmark.app"

  zap trash: [
    "~/Library/Application Support/Viralmark",
    "~/Library/Input Methods/ViralmarkInput.app",
    "~/Library/Preferences/dev.satheez.viralmark.plist",
    "~/Library/Saved Application State/dev.satheez.viralmark.savedState",
  ]

  caveats <<~EOS
    Viralmark isn't registered with Apple's paid developer program, so the first time you open it
    macOS asks you to confirm. Open System Settings > Privacy & Security and click Open Anyway
    next to Viralmark.

    After installing, open Viralmark and press Install Viralmark on the Set Up page.
  EOS
end
