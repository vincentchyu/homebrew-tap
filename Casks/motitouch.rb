cask "motitouch" do
  version "0.1.0"
  sha256 "a3573de59eb18b403059a3c29b42b88be648347fc7bdf036a5f3b03cdfa06b0a"

  url "https://github.com/vincentchyu/motitouch/releases/download/v#{version}/MotiTouch-macOS-v#{version}.dmg"
  name "MotiTouch"
  desc "Minimalist macOS trackpad multi-touch gesture enhancer"
  homepage "https://github.com/vincentchyu/motitouch"

  depends_on macos: :sequoia

  app "MotiTouch.app"

  zap trash: [
    "~/Library/Application Support/MotiTouch",
    "~/Library/Preferences/com.vincentchyu.motitouch.plist",
  ]

  caveats <<~EOS
    MotiTouch 已安装至 /Applications/MotiTouch.app。

    如首次启动被 macOS Gatekeeper 拦截（Ad-hoc 自签名），可运行：
      xattr -dr com.apple.quarantine /Applications/MotiTouch.app
  EOS
end
