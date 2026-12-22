cask "solidcraft" do
  version "0.69.2"
  sha256 "a4c980026871866459bbb50aee18d820da3b2b0b93295ab376a1c34ec2634af2"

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
