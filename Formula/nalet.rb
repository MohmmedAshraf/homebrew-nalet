class Nalet < Formula
  desc "A Valet-like dev environment manager for Node.js frameworks"
  homepage "https://github.com/MohmmedAshraf/nalet"
  version "0.1.2"
  license "MIT"

  if Hardware::CPU.arm?
    url "https://github.com/MohmmedAshraf/nalet/releases/download/v#{version}/nalet-aarch64-apple-darwin.tar.gz"
    sha256 "26c77cb12b6d5535361a5f9c5e62129b3b229cdc0f6f02a15e0461dd76468614"
  else
    url "https://github.com/MohmmedAshraf/nalet/releases/download/v#{version}/nalet-x86_64-apple-darwin.tar.gz"
    sha256 "eeda37394ec86d5541dcc98af417e0f6aef658bf18ca421fc17048656c19330c"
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
