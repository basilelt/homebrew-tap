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
    bin.write_exec_script libexec/"venv/bin/vibe"
  end

  post_install_steps do
    remove "venv", base: :libexec, recursive: true
    run "python/bin/python3", base: :libexec,
        args:           ["-m", "venv", "{{libexec}}/venv"],
        writable_paths: ["venv"], writable_base: :libexec
    run "venv/bin/python", base: :libexec,
        args:           ["-m", "pip", "install", "--no-index", "--no-cache-dir",
                         "--disable-pip-version-check", "--find-links", "{{libexec}}/wheels", "mistral-vibe"],
        writable_paths: ["venv"], writable_base: :libexec
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/vibe --version")
  end
end
