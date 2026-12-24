cask "pasteflow" do
  version "0.3.10"
  sha256 "5ed436e1cad4a6e30144751dbfa0232b28e53caa086af3593d3543aec741e345"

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
