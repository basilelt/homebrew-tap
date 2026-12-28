class Overseer < Formula
  desc "Daemon and CLI that supervise coding agent sessions"
  homepage "https://github.com/basilelt/overseer"

  on_macos do
    on_arm do
      url "https://github.com/basilelt/overseer/releases/download/v0.40.5/overseer-0.40.5-aarch64-apple-darwin"
      sha256 "c532c586d05329b16ed3a01e56dec5e7f217bacf1b427158d037bbd727f2bb25"
    end
    on_intel do
      url "https://github.com/basilelt/overseer/releases/download/v0.40.5/overseer-0.40.5-x86_64-apple-darwin"
      sha256 "8c21997e4e691bdf661c41ef47b8e7fae6a6f08b152053362150fff3bd0c14f8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/basilelt/overseer/releases/download/v0.40.5/overseer-0.40.5-aarch64-unknown-linux-musl"
      sha256 "ce745f8a7131c71c4710a30830f00d0a79a439a5a963e6fac25a80f34c4120dc"
    end
    on_intel do
      url "https://github.com/basilelt/overseer/releases/download/v0.40.5/overseer-0.40.5-x86_64-unknown-linux-musl"
      sha256 "67eaac93a9069f4d3e8a096df9ba1725a141824e19fb304467fb99bb944d671a"
    end
  end

  def install
    bin.install Dir["overseer-*"].first => "overseer"
  end

  test do
    assert_match "\"version\":\"#{version}\"", shell_output("#{bin}/overseer version --json")
  end
end
