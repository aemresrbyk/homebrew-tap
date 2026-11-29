cask "pilothouse" do
  arch arm: "arm64", intel: "x64"

  version :latest
  sha256 :no_check

  url "https://github.com/aemresrbyk/pilothouse/releases/latest/download/Pilothouse-#{arch}-mac.zip"
  name "Pilothouse"
  desc "Run coding agents side by side and approve them from your phone"
  homepage "https://usepilothouse.com"

  auto_updates true
  depends_on macos: ">= :monterey"

  app "Pilothouse.app"

  zap trash: [
    "~/.pilothouse",
    "~/Library/Application Support/Pilothouse",
    "~/Library/Preferences/com.aemresrbyk.pilothouse.plist",
  ]
end
