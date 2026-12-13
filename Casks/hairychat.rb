cask "hairychat" do
  version "2.11.6,358007"
  sha256 "03da521d53db07817087b1576fcb63806e812a795242c86563eaf11ad80f59f0"

  url "https://github.com/basilelt/hairychat/releases/download/v#{version.csv.first}-hairy.#{version.csv.second.to_i % 100}/HairyChat-#{version.csv.first}-hairy.#{version.csv.second.to_i % 100}-macos.zip"
  name "HairyChat"
  desc "Matrix client, a FluffyChat fork"
  homepage "https://github.com/basilelt/hairychat"

  livecheck do
    skip "Bumped by the HairyChat release workflow"
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :monterey

  app "HairyChat.app"

  zap trash: [
    "~/Library/Application Support/io.github.basilelt.hairychat",
    "~/Library/Caches/io.github.basilelt.hairychat",
    "~/Library/Containers/io.github.basilelt.hairychat",
    "~/Library/HTTPStorages/io.github.basilelt.hairychat",
    "~/Library/Preferences/io.github.basilelt.hairychat.plist",
    "~/Library/Saved Application State/io.github.basilelt.hairychat.savedState",
    "~/Library/WebKit/io.github.basilelt.hairychat",
  ]
end
