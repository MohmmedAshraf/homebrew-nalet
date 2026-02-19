cask "nalet" do
  version "0.1.3"

  if Hardware::CPU.arm?
    url "https://github.com/MohmmedAshraf/nalet/releases/download/v#{version}/nalet_0.1.3_aarch64.dmg"
    sha256 "0eb4ab1955bb2461e946f3e0a4d2151ed50909d028a06eba6c561a807ab61959"
  else
    url "https://github.com/MohmmedAshraf/nalet/releases/download/v#{version}/nalet_0.1.3_x64.dmg"
    sha256 "5d736a83a028da96cbd68e8ad4230a539b1e1abe4176f1b8082001ccfc79c5f0"
  end

  name "Nalet"
  desc "Dev environment manager for Node.js frameworks"
  homepage "https://github.com/MohmmedAshraf/nalet"

  app "nalet.app"

  zap trash: [
    "~/.nalet",
  ]
end
