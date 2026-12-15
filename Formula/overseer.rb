class Overseer < Formula
  desc "Daemon and CLI that supervise coding agent sessions"
  homepage "https://github.com/basilelt/overseer"

  on_macos do
    on_arm do
      url "https://github.com/basilelt/overseer/releases/download/v0.40.2/overseer-0.40.2-aarch64-apple-darwin"
      sha256 "aebb92bd1d204192e1bf4cbc339b16376cf130a18f86f9c810db4f143ba58819"
    end
    on_intel do
      url "https://github.com/basilelt/overseer/releases/download/v0.40.2/overseer-0.40.2-x86_64-apple-darwin"
      sha256 "9ba699cb5cbf812f25ab20b5c0fe0c74c492234010af7cf143d3769806c38c4a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/basilelt/overseer/releases/download/v0.40.2/overseer-0.40.2-aarch64-unknown-linux-musl"
      sha256 "13a274504cd8c286d1fa44369985bf204623603e945cd49eb5389db277d9833f"
    end
    on_intel do
      url "https://github.com/basilelt/overseer/releases/download/v0.40.2/overseer-0.40.2-x86_64-unknown-linux-musl"
      sha256 "5a5babad54a588d35054b5acc35718d81fd6ce2af1ff9dbdc7a9b7ba74c1013e"
    end
  end

  def install
    bin.install Dir["overseer-*"].first => "overseer"
  end

  test do
    assert_match "\"version\":\"#{version}\"", shell_output("#{bin}/overseer version --json")
  end
end
