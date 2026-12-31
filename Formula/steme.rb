class Steme < Formula
  desc "Static architecture-conformance checker"
  homepage "https://steme.dev"
  url "https://github.com/steme-dev/homebrew-tap/releases/download/v0.1.0-pre.4/steme-0.1.0-aarch64-apple-darwin.tar.gz"
  version "0.1.0-pre.4"
  sha256 "3880a2b288b1d3181578ed4a8c58d4f7b496f4b5d19a925c59ae62a5a3b65e0e"
  license any_of: ["MIT", "Apache-2.0"]

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "steme"
    doc.install "README.md", "LICENSE-MIT", "LICENSE-APACHE", "THIRD-PARTY-LICENSES.md"
  end

  test do
    system bin/"steme", "--version"
  end
end
