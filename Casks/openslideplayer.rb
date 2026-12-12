cask "openslideplayer" do
  version "0.3.2"
  sha256 "7f7d05930317a81f9937271863ff5822b054be1d681adca0206c1a081eb13a4f"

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
