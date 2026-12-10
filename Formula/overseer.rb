class Overseer < Formula
  desc "Daemon and CLI that supervise coding agent sessions"
  homepage "https://github.com/basilelt/overseer"

  on_macos do
    on_arm do
      url "https://github.com/basilelt/overseer/releases/download/v0.40.1/overseer-0.40.1-aarch64-apple-darwin"
      sha256 "02ce966e1ddad0c8c73a41cc658514ed7f84e558752b1a567da84f4f3d9ab0ba"
    end
    on_intel do
      url "https://github.com/basilelt/overseer/releases/download/v0.40.1/overseer-0.40.1-x86_64-apple-darwin"
      sha256 "e1973660995dc1d96ae4177169549bcd97e6232650343428efe6390f46e53554"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/basilelt/overseer/releases/download/v0.40.1/overseer-0.40.1-aarch64-unknown-linux-musl"
      sha256 "251d369d00c1d1af1bc7dee654fb9902edf8d86dd124ac3326a2e5509bd04b7d"
    end
    on_intel do
      url "https://github.com/basilelt/overseer/releases/download/v0.40.1/overseer-0.40.1-x86_64-unknown-linux-musl"
      sha256 "cde3b07f9a1a5be835460778d429e0e6b30c9ababd5275d993c24f25c964a314"
    end
  end

  def install
    bin.install Dir["overseer-*"].first => "overseer"
  end

  test do
    assert_match "\"version\":\"#{version}\"", shell_output("#{bin}/overseer version --json")
  end
end
