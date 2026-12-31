class StemeWorkbench < Formula
  desc "Window on a steme standard while an agent writes it"
  homepage "https://github.com/steme-dev/steme-workbench"
  url "https://github.com/steme-dev/homebrew-tap/releases/download/v0.1.0-pre.5/steme-workbench-0.1.0-pre.5-aarch64-apple-darwin.tar.gz"
  version "0.1.0-pre.5"
  sha256 "752052ef2a6b3d75495f3b3f7aa21c10e93aa711dd8ea8192cbebebe0828e505"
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
