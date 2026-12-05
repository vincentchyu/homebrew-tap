cask "soniclens-bridge" do
  version "1.0.1"
  sha256 "9179c21c901e2c16e964da1c911c76d7b636a2d279246fdec56654d4d1a3a74a"

  url "https://github.com/vincentchyu/sonic-lens/releases/download/v#{version}/SoniclensBridge-macOS-v#{version}.dmg"
  name "Soniclens Bridge"
  desc "Native macOS companion app for SonicLens music scrobbler and AI insight studio"
  homepage "https://github.com/vincentchyu/sonic-lens"

  depends_on macos: :sonoma

  app "Soniclens Bridge.app"

  zap trash: [
    "~/Library/Preferences/com.vincentchyu.soniclens-bridge.mac.plist",
    "~/Library/Application Support/SoniclensBridge",
    "~/Library/Caches/com.vincentchyu.soniclens-bridge.mac",
  ]

  caveats <<~EOS
    Soniclens Bridge 已安装至 /Applications/Soniclens Bridge.app。
    
    如首次启动被 macOS Gatekeeper 拦截（Ad-hoc 自签名），可运行：
      xattr -dr com.apple.quarantine "/Applications/Soniclens Bridge.app"
  EOS
end
