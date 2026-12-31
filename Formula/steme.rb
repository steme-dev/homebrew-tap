class Steme < Formula
  desc "Static architecture-conformance checker"
  homepage "https://steme.dev"
  url "https://github.com/steme-dev/homebrew-tap/releases/download/v0.1.0-pre.5/steme-0.1.0-aarch64-apple-darwin.tar.gz"
  version "0.1.0-pre.5"
  sha256 "80f8eb9d8ae86f0846581df25fb9024cb5c3ac94fe2897e2f6c3b1a193645937"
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
