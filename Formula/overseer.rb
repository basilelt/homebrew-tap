class Overseer < Formula
  desc "Daemon and CLI that supervise coding agent sessions"
  homepage "https://github.com/basilelt/overseer"

  on_macos do
    on_arm do
      url "https://github.com/basilelt/overseer/releases/download/v0.40.4/overseer-0.40.4-aarch64-apple-darwin"
      sha256 "5b1873fc26da323b69d7d63dbb81c8ea9b9772af186ace973590ee85eb912010"
    end
    on_intel do
      url "https://github.com/basilelt/overseer/releases/download/v0.40.4/overseer-0.40.4-x86_64-apple-darwin"
      sha256 "5e1a4eaa3b709de4833ebfa6d85737660e077ff61214fefc403ae0252bc32a2d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/basilelt/overseer/releases/download/v0.40.4/overseer-0.40.4-aarch64-unknown-linux-musl"
      sha256 "eaa23c874efd3f08db8978188e20d72466bacfc56c9566902d5076ed756a1e09"
    end
    on_intel do
      url "https://github.com/basilelt/overseer/releases/download/v0.40.4/overseer-0.40.4-x86_64-unknown-linux-musl"
      sha256 "b18b90f926d9453f8240ae7e29cfcda1c85fd6b9a53af914b2e8dbcd5b1e6cd7"
    end
  end

  def install
    bin.install Dir["overseer-*"].first => "overseer"
  end

  test do
    assert_match "\"version\":\"#{version}\"", shell_output("#{bin}/overseer version --json")
  end
end
