class Nalet < Formula
  desc "A Valet-like dev environment manager for Node.js frameworks"
  homepage "https://github.com/MohmmedAshraf/nalet"
  version "0.1.3"
  license "MIT"

  if Hardware::CPU.arm?
    url "https://github.com/MohmmedAshraf/nalet/releases/download/v#{version}/nalet-aarch64-apple-darwin.tar.gz"
    sha256 "5740c71daf3441418639c90cc055a08baa22da7afd8ed6385d9e171c0c95d21c"
  else
    url "https://github.com/MohmmedAshraf/nalet/releases/download/v#{version}/nalet-x86_64-apple-darwin.tar.gz"
    sha256 "cf12f0a116b96cb25062090c5826c8ae144f09e448f61f2615bfdaea575f47d6"
  end

  depends_on :macos
  depends_on "dnsmasq"
  depends_on "node"

  def install
    bin.install "nalet"
  end

  test do
    assert_match "nalet", shell_output("#{bin}/nalet --version")
  end
end
