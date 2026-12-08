cask "cuerecord" do
  version "2.0.4"
  sha256 "eb3fc7251de33111f4cd19061fd9e839bdea84a512195c607171865275953862"

  url "https://github.com/nolangz/CueRecord/releases/download/v#{version}/CueRecord-v#{version}.dmg"
  name "CueRecord"
  desc "Screen recorder with teleprompter, camera overlay and system audio capture"
  homepage "https://github.com/nolangz/CueRecord"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sonoma

  app "CueRecord.app"

  zap trash: "~/Library/Containers/com.nolanlai.cuerecord"
end
