class Steme < Formula
  desc "Static architecture-conformance checker"
  homepage "https://steme.dev"
  url "https://github.com/steme-dev/homebrew-tap/releases/download/v0.1.0-pre.1/steme-0.1.0-aarch64-apple-darwin.tar.gz"
  version "0.1.0-pre.1"
  sha256 "0fa63eb589e7ac7b12ac3652effc658f1c5bb69e6f894c29deb6bf8268fb0578"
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
