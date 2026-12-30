class StemeWorkbench < Formula
  desc "Window on a steme standard while an agent writes it"
  homepage "https://steme.dev"
  url "https://github.com/steme-dev/homebrew-tap/releases/download/v0.1.0-pre.1/steme-workbench-0.1.0-pre.1-aarch64-apple-darwin.tar.gz"
  version "0.1.0-pre.1"
  sha256 "95a01f2693bcb029f0390161a1c321f2f9284b6512ed09abe44c6aa8c41bfa2d"
  license :cannot_represent

  depends_on arch: :arm64
  depends_on :macos
  depends_on "steme-dev/tap/steme"

  def install
    bin.install "steme-workbench"
    doc.install "README.md", "LICENSE.txt", "THIRD-PARTY-NOTICES.txt"
  end

  test do
    system bin/"steme-workbench", "--version"
  end
end
