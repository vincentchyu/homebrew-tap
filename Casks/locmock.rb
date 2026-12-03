cask "locmock" do
  version "0.1.0"
  sha256 "b881e8872634b97db51c62edd7ca039055a60d8166778c72ffc3a0ed7a2dc358"

  url "https://github.com/vincentchyu/locmock/releases/download/v#{version}/LocMock-macOS-v#{version}.dmg"
  name "LocMock"
  desc "Jailbreak-free iOS USB location simulation app for macOS"
  homepage "https://github.com/vincentchyu/locmock"

  depends_on macos: :sonoma

  app "LocMock.app"
  binary "#{appdir}/LocMock.app/Contents/Helpers/locmock"

  zap trash: [
    "~/.locmock",
  ]

  caveats <<~EOS
    📍 LocMock 桌面应用与内嵌 CLI 已安装完成！

    提示：
    1. 本应用使用本地自签名（Ad-hoc），如首次启动被 macOS 拦截（或系统设置一直提示「仍要打开」）：
       建议改用免隔离参数安装或重装：
         brew reinstall --cask --no-quarantine vincentchyu/tap/locmock
       或手动清除隔离属性后重开「系统设置」：
         xattr -dr com.apple.quarantine /Applications/LocMock.app
    2. 请使用支持数据传输的 USB 线连接 iPhone 并点击「信任此电脑」。
    3. 如仅需在终端使用命令行，也可直接使用 `locmock devices` 等指令。
  EOS
end
