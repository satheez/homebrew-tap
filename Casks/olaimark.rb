cask "olaimark" do
  version "3.5.0"
  sha256 "ffd1952adcd66b4933d837259e90343155e92340a8a1fdda6894ce76ac1ea61e"

  url "https://github.com/satheez/olaimark/releases/download/v#{version}/Olaimark-#{version}.zip"
  name "Olaimark"
  desc "Encrypted notes in English and Tamil, kept in a folder you sync"
  homepage "https://github.com/satheez/olaimark"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :sonoma"

  app "Olaimark.app"

  zap trash: [
    "~/Library/Application Support/Olaimark",
    "~/Library/Preferences/dev.satheez.olaimark.plist",
    "~/Library/Saved Application State/dev.satheez.olaimark.savedState",
  ]

  caveats <<~EOS
    Olaimark isn't registered with Apple's paid developer program, so the first time you open it
    macOS asks you to confirm. Open System Settings > Privacy & Security and click Open Anyway
    next to Olaimark.
  EOS
end
