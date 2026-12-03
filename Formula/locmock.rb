class Locmock < Formula
  desc "Jailbreak-free iOS USB location simulation CLI for macOS"
  homepage "https://github.com/vincentchyu/locmock"
  version "0.1.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/vincentchyu/locmock/releases/download/v#{version}/locmock-darwin-arm64"
      sha256 "4157ce2ecba951612d3d0edcd52e24b20ecf800fbd9c25f0e0a9aa57f81e9507"
    else
      url "https://github.com/vincentchyu/locmock/releases/download/v#{version}/locmock-darwin-amd64"
      sha256 "3282992511d0492aa0a7ad0e6c02ad2100d3d149cae6e940726e3b90bff58cc1"
    end
  end

  def install
    if Hardware::CPU.arm?
      bin.install "locmock-darwin-arm64" => "locmock"
    else
      bin.install "locmock-darwin-amd64" => "locmock"
    end

    chmod 0555, bin/"locmock"
  end

  def caveats
    <<~EOS
      📍 locmock CLI 已安装完成！

      常用命令：
        locmock devices
        locmock prepare
        locmock set --lat 39.915017 --lng 116.444587 --crs mapkit --name "北京" --hold
        locmock reset

      如需安装完整 macOS 图形桌面客户端，请运行：
        brew install --cask --no-quarantine vincentchyu/tap/locmock
    EOS
  end

  test do
    assert_match "locmock", shell_output("#{bin}/locmock --help 2>&1", 2)
    assert_match "v#{version}", shell_output("#{bin}/locmock version")
  end
end
