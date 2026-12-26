cask "solidcraft" do
  version "0.73.0"
  sha256 "fad06f7d0b01028a48e7966b39c22cea7c85b44717f9743b243fcf38c0ffa6a5"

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
