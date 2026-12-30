class Steme < Formula
  desc "Static architecture-conformance checker"
  homepage "https://steme.dev"
  url "https://github.com/steme-dev/homebrew-tap/releases/download/v0.1.0-pre.2/steme-0.1.0-aarch64-apple-darwin.tar.gz"
  version "0.1.0-pre.2"
  sha256 "509cc1fcd9f62b48bcd5ba65ea3461c10afd4ab73a28f5aeb050488b5bc05b64"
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
