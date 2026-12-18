cask "hocus" do
  version "1.0.1"
  sha256 "c34c678f9f78a7ac792ddd5a727466eab85018fc49f91e449f4a05420110dfb2"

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
