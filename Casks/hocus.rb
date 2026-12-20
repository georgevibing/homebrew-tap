cask "hocus" do
  version "1.0.2"
  sha256 "aa9fbf6d9fa57794fa8677e9e0fb39812b5933775e61e876e8c9eb1519e69081"

  url "https://updates.gethocus.com/releases/#{version}/Hocus-#{version}-macos-aarch64.zip"
  name "Hocus"
  desc "Keyboard-driven application launcher"
  homepage "https://gethocus.com/"

  livecheck do
    url "https://updates.gethocus.com/channels/stable.json"
    strategy :json do |json|
      json["version"]
    end
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :ventura

  app "Hocus.app"
  binary "#{appdir}/Hocus.app/Contents/MacOS/hocus-cli", target: "hocus"

  uninstall launchctl: "com.gethocus.hocus",
            quit:      "com.gethocus.hocus"

  zap trash: [
    "~/Library/Application Support/Hocus",
    "~/Library/Caches/Hocus",
    "~/Library/LaunchAgents/com.gethocus.hocus.plist",
    "~/Library/Logs/Hocus",
    "~/Library/Preferences/com.gethocus.hocus.plist",
  ]
end
