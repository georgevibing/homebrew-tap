cask "hocus" do
  version "1.0.0"
  sha256 "b200798af8a855af798c48528c47d1d4244d908e556998fbb536d11e3893266d"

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
