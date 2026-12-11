cask "openslideplayer" do
  version "0.3.0"
  sha256 "a4af43d33681f936c5a677931d6d891ee7a52516a1c915ed2d7b508b3133a89f"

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
