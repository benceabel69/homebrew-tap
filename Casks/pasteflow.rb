cask "pasteflow" do
  version "0.3.7"
  sha256 "04cc888d990c71af1e30c6b46f0af68a3dd1281f9ce59a802cb39ebeb7c1d522"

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
