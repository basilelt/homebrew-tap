class MistralVibe < Formula
  desc "Minimal CLI coding agent by Mistral"
  homepage "https://github.com/mistralai/mistral-vibe"
  url "https://github.com/basilelt/homebrew-tap/releases/download/vibe-3.2.9/mistral-vibe-3.2.9-macos-x86_64.tar.gz"
  version "3.2.9"
  sha256 "0000000000000000000000000000000000000000000000000000000000000000"
  license "Apache-2.0"

  depends_on arch: :x86_64
  depends_on :macos

  def install
    libexec.install "python", "wheels"
    system libexec/"python/bin/python3", "-m", "venv", libexec/"venv"
    system libexec/"venv/bin/python", "-m", "pip", "install",
           "--no-index", "--no-cache-dir", "--disable-pip-version-check",
           "--find-links", libexec/"wheels", "mistral-vibe==#{version}"
    rm_r libexec/"wheels"
    bin.install_symlink libexec/"venv/bin/vibe"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/vibe --version")
  end
end
