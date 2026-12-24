cask "pasteflow" do
  version "0.3.5"
  sha256 "6a04bc76e844c7daf224ef609f9edc1be6c9516ddd79717cf3f49743a359069e"

  url "https://pasteflow.ai/updates/PasteFlow-#{version}.zip"
  name "PasteFlow"
  desc "Clipboard and screenshot history with search"
  homepage "https://pasteflow.ai/"

  livecheck do
    url "https://pasteflow.ai/updates/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on macos: :sonoma

  app "PasteFlow.app"

  uninstall quit: "com.huftek.pasteflow"

  zap trash: [
    "~/Library/Application Support/PasteFlow",
    "~/Library/Caches/com.huftek.pasteflow",
    "~/Library/HTTPStorages/com.huftek.pasteflow",
    "~/Library/Preferences/com.huftek.pasteflow.plist",
  ]
end
