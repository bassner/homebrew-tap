cask "openslideplayer" do
  version "0.4.0"
  sha256 "1663d087216a55b343e6132ef9bcd118115af556b3f8fc02271c13336d80a66a"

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
