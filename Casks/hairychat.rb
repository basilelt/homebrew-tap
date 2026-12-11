cask "hairychat" do
  version "2.11.6-hairy.2"
  sha256 "aa719ff3618241289575d2f9080794cf123b1aa02da7f1dfd2e54166b99a2e62"

  url "https://github.com/basilelt/hairychat/releases/download/v#{version}/HairyChat-#{version}-macos.zip"
  name "HairyChat"
  desc "Matrix client, a FluffyChat fork"
  homepage "https://github.com/basilelt/hairychat"

  livecheck do
    url :url
    regex(/^v?(\d+(?:\.\d+)+-hairy\.\d+)$/i)
    strategy :github_latest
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
