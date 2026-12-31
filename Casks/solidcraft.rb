cask "solidcraft" do
  version "0.79.0"
  sha256 "d5fc382ad961a8df25a812630927e1d79f07017cb2e89b1d6a71b40609f56931"

  url "https://github.com/tangency-labs/solidcraft/releases/download/v#{version}/solidcraft-#{version}-macos-universal.dmg"
  name "SolidCraft"
  desc "Open-source parametric 3D CAD application built in Rust"
  homepage "https://solidcraft.io/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on :macos

  app "SolidCraft.app"
  binary "#{appdir}/SolidCraft.app/Contents/MacOS/solidcraft-cli"

  caveats <<~EOS
    If you previously had SolveCraft.app, move it to the Bin.
  EOS
end
