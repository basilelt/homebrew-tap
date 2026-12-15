cask "hairychat" do
  version "2.12.0,358204"
  sha256 "72dab6408a5edc6afee2999a2143d9d802080a823e9f4930f13453e82ab9af9f"

  hairy = version.csv.second.to_i % 100
  url "https://github.com/basilelt/hairychat/releases/download/v#{version.csv.first}-hairy.#{hairy}/HairyChat-#{version.csv.first}-hairy.#{hairy}-macos.zip"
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
