cask "sangamark" do
  version "0.1.0"
  sha256 "26a35a7fd72294a3d3499a4050e255ee0b7d7a3935762d19693421d0eb2702c8"

  url "https://github.com/satheez/sangamark/releases/download/v#{version}/Sangamark_#{version}_universal.dmg"
  name "Sangamark"
  desc "Write Markdown documents with your team, on your own server"
  homepage "https://github.com/satheez/sangamark"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :big_sur"

  app "Sangamark.app"

  zap trash: [
    "~/Library/Application Support/dev.satheez.sangamark",
    "~/Library/Caches/dev.satheez.sangamark",
    "~/Library/Preferences/dev.satheez.sangamark.plist",
    "~/Library/Saved Application State/dev.satheez.sangamark.savedState",
    "~/Library/WebKit/dev.satheez.sangamark",
  ]

  caveats <<~EOS
    Sangamark signs in to a server that your team runs. To set one up, see
    https://github.com/satheez/sangamark#run-it-on-a-server

    Sangamark isn't registered with Apple's paid developer program, so the first time you open it
    macOS asks you to confirm. Open System Settings > Privacy & Security and click Open Anyway
    next to Sangamark.
  EOS
end
