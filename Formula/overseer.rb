class Overseer < Formula
  desc "Daemon and CLI that supervise coding agent sessions"
  homepage "https://github.com/basilelt/overseer"

  on_macos do
    on_arm do
      url "https://github.com/basilelt/overseer/releases/download/v0.40.3/overseer-0.40.3-aarch64-apple-darwin"
      sha256 "c91f038de6341d537619250eac4e2db1003e38678042f41730caadde5a5972d5"
    end
    on_intel do
      url "https://github.com/basilelt/overseer/releases/download/v0.40.3/overseer-0.40.3-x86_64-apple-darwin"
      sha256 "ab6ad6db8a72b7211386e647a17a52d56941f38f5c8aa5eb18e336af5018e2b9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/basilelt/overseer/releases/download/v0.40.3/overseer-0.40.3-aarch64-unknown-linux-musl"
      sha256 "291fbeb26f681b3ba63a9ad351807b5c8c0e86a901f19afdaa3a9a3aa0233f5d"
    end
    on_intel do
      url "https://github.com/basilelt/overseer/releases/download/v0.40.3/overseer-0.40.3-x86_64-unknown-linux-musl"
      sha256 "1ed35f936af12b6168bb70fb934ec161775c3c616c5302e9dac897920a655147"
    end
  end

  def install
    bin.install Dir["overseer-*"].first => "overseer"
  end

  test do
    assert_match "\"version\":\"#{version}\"", shell_output("#{bin}/overseer version --json")
  end
end
