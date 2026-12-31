class StemeWorkbench < Formula
  desc "Window on a steme standard while an agent writes it"
  homepage "https://github.com/steme-dev/steme-workbench"
  url "https://github.com/steme-dev/homebrew-tap/releases/download/v0.1.0-pre.4/steme-workbench-0.1.0-pre.4-aarch64-apple-darwin.tar.gz"
  version "0.1.0-pre.4"
  sha256 "63e8fad959c4ecdab33170d4c93540eac6574c3d2a05db1dc7ffce5046589008"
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
