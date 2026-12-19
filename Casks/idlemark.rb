cask "idlemark" do
  version "1.0.0"
  sha256 "432c9f8b2730a7a1dce1380423c4e4145f98981160cbeb842cd4a0f7ef9ab400"

  url "https://github.com/satheez/idlemark/releases/download/v#{version}/Idlemark-#{version}-mac.zip"
  name "Idlemark"
  desc "Shows what uses memory and storage, and clears caches safely"
  homepage "https://github.com/satheez/idlemark"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :sonoma"

  app "Idlemark.app"

  zap trash: [
    "~/Library/Preferences/dev.satheez.idlemark.plist",
    "~/Library/Saved Application State/dev.satheez.idlemark.savedState",
  ]

  caveats <<~EOS
    Idlemark isn't registered with Apple's paid developer program, so the first time you open it
    macOS asks you to confirm. Open System Settings > Privacy & Security and click Open Anyway
    next to Idlemark.
  EOS
end
