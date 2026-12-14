cask "openslideplayer" do
  version "0.5.0"
  sha256 "c63bdba466801fa02363c7d8a5b9e6a42dcc0ea797cefe3afaa6e9896e0ff85e"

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
