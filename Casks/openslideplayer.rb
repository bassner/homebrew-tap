cask "openslideplayer" do
  version "0.4.1"
  sha256 "cea587ca6966563d0bcba33620092d3f90dc0ead360a84e05872908b46bc30b1"

  url "https://github.com/bassner/openslideplayer/releases/download/v#{version}/OpenSlidePlayer-#{version}-arm64.dmg"
  name "OpenSlidePlayer"
  desc "Open and present open-slide decks like Keynote"
  homepage "https://github.com/bassner/openslideplayer"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :ventura

  app "OpenSlidePlayer.app"

  zap trash: [
    "~/Library/Application Support/OpenSlidePlayer",
    "~/Library/Caches/openslideplayer-updater",
    "~/Library/Preferences/app.openslideplayer.plist",
    "~/Library/Saved Application State/app.openslideplayer.savedState",
  ]
end
