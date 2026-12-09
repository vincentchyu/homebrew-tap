cask "motitouch" do
  version "0.1.1"
  sha256 "c33ea4903af783fb9d8746d52521c46f77d356b59d393b6c6d1ca675914bf853"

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
