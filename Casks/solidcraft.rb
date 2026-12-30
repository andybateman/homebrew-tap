cask "solidcraft" do
  version "0.78.0"
  sha256 "0a5428b46a8ecfd7ddaba6b03f370d1cac5e93eed70b06b47cce3c0b948c649d"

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
