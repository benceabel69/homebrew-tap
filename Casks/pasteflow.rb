cask "pasteflow" do
  version "0.3.9"
  sha256 "44691941cbd1d7da66a41277713b8fa783d2a3605b4e6df6c9efdddd13d3fca1"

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
