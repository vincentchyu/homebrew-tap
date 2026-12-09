cask "motitouch" do
  version "0.2.0"
  sha256 "594b253d5482faafff372125a406242dd2cdb03cf7e9c2097139f4e8a9e5cf77"

  url "https://github.com/vincentchyu/motitouch/releases/download/v#{version}/MotiTouch-macOS-v#{version}.dmg"
  name "MotiTouch"
  desc "Minimalist macOS trackpad multi-touch gesture enhancer"
  homepage "https://github.com/vincentchyu/motitouch"

  depends_on macos: :sequoia

  app "MotiTouch.app"

  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{appdir}/MotiTouch.app"],
                   must_succeed: false
  end

  zap trash: [
    "~/Library/Application Support/MotiTouch",
    "~/Library/Preferences/com.vincentchyu.motitouch.plist",
  ]

  caveats <<~EOS
    MotiTouch 已安装至 /Applications/MotiTouch.app，并已自动清理 Gatekeeper 隔离属性。
    首次运行请在「系统设置 → 隐私与安全性」中勾选「辅助功能」（开启三指拖拽时还需勾选「输入监控」）。
    如极少数情况下仍被 Gatekeeper 拦截，可手动执行：
      xattr -dr com.apple.quarantine /Applications/MotiTouch.app
  EOS
end
