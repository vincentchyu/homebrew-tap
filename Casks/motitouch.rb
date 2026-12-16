cask "motitouch" do
  version "0.4.0"
  sha256 "3fbf2fd500780ec83813811750723dd1a45619c5284483d2756b5da906e6f3da"

  url "https://github.com/vincentchyu/motitouch/releases/download/v#{version}/MotiTouch-macOS-v#{version}.dmg"
  name "MotiTouch"
  desc "Minimalist macOS trackpad multi-touch gesture enhancer"
  homepage "https://github.com/vincentchyu/motitouch"

  depends_on macos: :sequoia

  app "MotiTouch.app"

  postflight_steps do
    run "/usr/bin/xattr",
        args: ["-dr", "com.apple.quarantine", "{{appdir}}/MotiTouch.app"],
        must_succeed: false
  end

  zap trash: [
    "~/Library/Application Support/MotiTouch",
    "~/Library/Preferences/com.vincentchyu.motitouch.plist",
  ]

  caveats <<~EOS
    MotiTouch 已安装至 /Applications/MotiTouch.app，并已自动清理 Gatekeeper 隔离属性。
    首次运行请在「系统设置 → 隐私与安全性」中勾选「辅助功能」。
    如极少数情况下仍被 Gatekeeper 拦截，可手动执行：
      xattr -dr com.apple.quarantine /Applications/MotiTouch.app
  EOS
end
