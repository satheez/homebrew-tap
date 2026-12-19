cask "solmark" do
  version "0.1.0"
  sha256 "898afa156197e332dbd361cd6773cee5f393d241724d8937b2ea6f82b45b0369"

  url "https://github.com/satheez/solmark/releases/download/v#{version}/Solmark-#{version}-mac.zip"
  name "Solmark"
  desc "Tamil spell checking for every app that checks spelling"
  homepage "https://github.com/satheez/solmark"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :sonoma"

  app "Solmark.app"

  zap trash: [
    "~/Library/Application Support/Solmark",
    "~/Library/Group Containers/group.com.apple.AppleSpell/Library/Spelling/ta.aff",
    "~/Library/Group Containers/group.com.apple.AppleSpell/Library/Spelling/ta.dic",
    "~/Library/Preferences/dev.satheez.solmark.plist",
    "~/Library/Saved Application State/dev.satheez.solmark.savedState",
    "~/Library/Spelling/ta.aff",
    "~/Library/Spelling/ta.dic",
  ]

  caveats <<~EOS
    Solmark isn't registered with Apple's paid developer program, so the first time you open it
    macOS asks you to confirm. Open System Settings > Privacy & Security and click Open Anyway
    next to Solmark.

    After installing, open Solmark and click Install Tamil Spelling on the Set Up page.
  EOS
end
