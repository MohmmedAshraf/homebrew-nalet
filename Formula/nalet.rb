class Nalet < Formula
  desc "A Valet-like dev environment manager for Node.js frameworks"
  homepage "https://github.com/MohmmedAshraf/nalet"
  version "0.1.4"
  license "MIT"

  if Hardware::CPU.arm?
    url "https://github.com/MohmmedAshraf/nalet/releases/download/v#{version}/nalet-aarch64-apple-darwin.tar.gz"
    sha256 "b23fa0044efe31a68b9fc91637f291745c0fb0030264fef2d022e0da42e41003"
  else
    url "https://github.com/MohmmedAshraf/nalet/releases/download/v#{version}/nalet-x86_64-apple-darwin.tar.gz"
    sha256 "0384ef80431b535ff219f4d861850a3111a5f0e269b863e0cbc536eb24b66e67"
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
