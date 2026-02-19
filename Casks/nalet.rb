cask "nalet" do
  version "0.1.4"

  if Hardware::CPU.arm?
    url "https://github.com/MohmmedAshraf/nalet/releases/download/v#{version}/nalet_0.1.4_aarch64.dmg"
    sha256 "7ca7a22f18e3d484b662d167a23d6360d254d5db2684a81077df521c7b497b8f"
  else
    url "https://github.com/MohmmedAshraf/nalet/releases/download/v#{version}/nalet_0.1.4_x64.dmg"
    sha256 "3713fc33e7168347c3962975eee6c942ed378e1b07b286da761e44368ab8de34"
  end

  name "Nalet"
  desc "Dev environment manager for Node.js frameworks"
  homepage "https://github.com/MohmmedAshraf/nalet"

  app "nalet.app"

  postflight do
    system_command "/usr/bin/xattr",
         args: ["-dr", "com.apple.quarantine", "#{appdir}/nalet.app"]
  end

  zap trash: [
    "~/.nalet",
  ]
end
