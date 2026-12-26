cask "serverpulse" do
  arch arm: "arm64", intel: "intel"

  version "0.9.2"
  sha256 arm:   "045329926bc84375f72ada2b33f477cc9eb43762ac1f25df0af3c3680d8799ec",
         intel: "6208d14e1ee9a6746d78c4bc20e50b32d8df92525d22c179d2f2212c3b62bbd8"

  on_arm do
    url "https://sp.3ar-soft.com/api/updates/download/ServerPulse-#{version}-macos-arm64.zip?asset=946791933",
        verified: "sp.3ar-soft.com/"
  end

  on_intel do
    url "https://sp.3ar-soft.com/api/updates/download/ServerPulse-#{version}-macos-x64.zip?asset=946793292",
        verified: "sp.3ar-soft.com/"
  end

  name "ServerPulse"
  desc "Native Rust + GPUI SSH/RDP/VNC client, dual-pane SFTP, and server monitor"
  homepage "https://3ar-soft.com/server-pulse/"

  livecheck do
    url "https://sp.3ar-soft.com/api/updates/latest"
    strategy :json do |json|
      json["version"]
    end
  end

  depends_on macos: ">= :ventura"

  app "ServerPulse.app"

  zap trash: [
    "~/.config/serverpulse",
    "~/Library/Application Support/ServerPulse",
    "~/Library/Preferences/com.soft3ar.serverpulse.plist",
    "~/Library/Saved Application State/com.soft3ar.serverpulse.savedState",
  ]
end
