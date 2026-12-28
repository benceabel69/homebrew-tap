cask "pasteflow" do
  version "0.3.12"
  sha256 "624477b50bb27d96954e32e57b4f7c12cd61e2928adfcd65cdee3883f09e55c5"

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
