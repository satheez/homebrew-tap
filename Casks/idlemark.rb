cask "idlemark" do
  version "2.0.0"
  sha256 "ad5e6211aa643863332e48c0839484a585c0ff31419561e31b3f55f733c64a42"

  url "https://github.com/satheez/idlemark/releases/download/v#{version}/Idlemark-#{version}-mac.zip"
  name "Idlemark"
  desc "Shows what uses memory and storage, and clears caches safely"
  homepage "https://satheez.dev/apps/idlemark/"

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
