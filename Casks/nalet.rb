cask "nalet" do
  version "0.1.2"

  if Hardware::CPU.arm?
    url "https://github.com/MohmmedAshraf/nalet/releases/download/v#{version}/nalet_0.1.2_aarch64.dmg"
    sha256 "efa68cbd936c4edd7dbebf22239cffacb7a25bd4691ac49e2e7bae327b67d490"
  else
    url "https://github.com/MohmmedAshraf/nalet/releases/download/v#{version}/nalet_0.1.2_x64.dmg"
    sha256 "7634b14c851301dba6a0f30f70270233492d11295acd27818ed9099581041d74"
  end

  name "Nalet"
  desc "Dev environment manager for Node.js frameworks"
  homepage "https://github.com/MohmmedAshraf/nalet"

  app "nalet.app"

  zap trash: [
    "~/.nalet",
  ]
end
