cask "whirlet" do
  version "1.7.1"
  sha256 "bff829d964de6d7e00fe681cd90dbb83ab7ebb4e86dd3ecdd70623069e609d55"

  url "https://github.com/theoleana/whirlet/releases/download/v#{version}/Whirlet-#{version}.dmg"
  name "Whirlet"
  desc "File converter that opens a wheel of choices when you drag files"
  homepage "https://github.com/theoleana/whirlet"

  livecheck do
    url "https://github.com/theoleana/whirlet/releases/latest/download/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Whirlet.app"

  uninstall quit: "local.personal.file-converter"

  zap trash: [
    "~/Library/Application Support/local.personal.file-converter",
    "~/Library/Caches/local.personal.file-converter",
    "~/Library/HTTPStorages/local.personal.file-converter",
    "~/Library/Preferences/local.personal.file-converter.plist",
  ]

  caveats <<~EOS
    Whirlet isn't registered with Apple, so macOS may block it the first time.
    If it does, click Done, then open System Settings > Privacy & Security,
    scroll down, and click Open Anyway beside the message about Whirlet.

    Whirlet has no window: look for its icon in the menu bar.
  EOS
end
