cask "hairychat" do
  version "2.12.0,358209"
  sha256 "d6e06e857b3e2914589e6aa341d6b82bbd8146c951270b8a24e4c6eb6605f8eb"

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
