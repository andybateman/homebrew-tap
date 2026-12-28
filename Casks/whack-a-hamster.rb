cask "whack-a-hamster" do
  version "1.0.0"
  sha256 "430397fffa8605fcd0d213c4069890a5b7247c5e260b63e710babb5ff74df038"

  url "https://github.com/andybateman/whack-a-hamster/releases/download/v#{version}/Whack-a-Hamster-#{version}.zip"
  name "Whack-a-Hamster"
  desc "Whack-a-mole for the Logitech MX Creative Keypad, starring hamsters"
  homepage "https://github.com/andybateman/whack-a-hamster"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :ventura

  app "Whack-a-Hamster.app"

  uninstall quit: "com.andybateman.whack-a-hamster"

  zap trash: "~/Library/Application Support/Whack-a-Hamster"
end
