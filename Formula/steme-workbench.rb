class StemeWorkbench < Formula
  desc "Window on a steme standard while an agent writes it"
  homepage "https://github.com/steme-dev/steme-workbench"
  url "https://github.com/steme-dev/homebrew-tap/releases/download/v0.1.0-pre.3/steme-workbench-0.1.0-pre.3-aarch64-apple-darwin.tar.gz"
  version "0.1.0-pre.3"
  sha256 "a87cf01c2bd7248272fdf26e5e9470f3d325e97ac04e1d66c03cc391ff045475"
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
