cask "idlemark" do
  version "1.1.0"
  sha256 "c4a309fbdb758d384e6c46d9a272b39901dde82690308d545353dd6073822117"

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
