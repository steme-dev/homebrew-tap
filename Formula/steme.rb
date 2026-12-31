class Steme < Formula
  desc "Static architecture-conformance checker"
  homepage "https://steme.dev"
  url "https://github.com/steme-dev/homebrew-tap/releases/download/v0.1.0-pre.3/steme-0.1.0-aarch64-apple-darwin.tar.gz"
  version "0.1.0-pre.3"
  sha256 "753462d4a03b12e4db73be895470594bfc5e322438665456f697d8d477fe76ca"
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
