cask "solidcraft" do
  version "0.75.0"
  sha256 "4ff19ee3fcfabbdd14669d0073a43c1a3ba1ebd18d2391c9a44db0b3ec2a5104"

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
