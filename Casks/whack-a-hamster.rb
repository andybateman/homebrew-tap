cask "whack-a-hamster" do
  version "1.1.0"
  sha256 "1dbefd3eab3ca9b4cee5b71e05e5e60f16f2174797a9ce8d15d0fefc799625bf"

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
