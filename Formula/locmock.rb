class Locmock < Formula
  desc "Jailbreak-free iOS USB location simulation CLI for macOS"
  homepage "https://github.com/vincentchyu/locmock"
  version "0.1.1"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/vincentchyu/locmock/releases/download/v#{version}/locmock-darwin-arm64"
      sha256 "b966fe7adfd9436b572eb253a6f1a8a1a61f7834bb5858d556d616dfd5b6e115"
    else
      url "https://github.com/vincentchyu/locmock/releases/download/v#{version}/locmock-darwin-amd64"
      sha256 "96fc8b10a91697281beb3e5e7bde78b82338bfdd16e812b1979f75b5dc183fb5"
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
        brew install --cask vincentchyu/tap/locmock
    EOS
  end

  test do
    assert_match "locmock", shell_output("#{bin}/locmock --help 2>&1", 2)
    assert_match "v#{version}", shell_output("#{bin}/locmock version")
  end
end
