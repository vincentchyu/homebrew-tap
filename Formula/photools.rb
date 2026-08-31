class Photools < Formula
  desc "Turn GPX tracks into GPS-tagged, location-aware photo libraries with offline geocoding"
  homepage "https://github.com/vincentchyu/photools"
  version "0.0.3"
  license "MIT"

  depends_on "exiftool"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/vincentchyu/photools/releases/download/v0.0.3/photools-darwin-arm64"
      sha256 "33c489af21f06894cf73de14d504b02bdccab3c857cc0bb3f3a55c1d66bb923e"
    else
      url "https://github.com/vincentchyu/photools/releases/download/v0.0.3/photools-darwin-amd64"
      sha256 "dc07ee5b65b5b573ad659b4c9d69511b9e19f5cfacf9aee878167e5d2b2c97a5"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/vincentchyu/photools/releases/download/v0.0.3/photools-linux-amd64"
      sha256 "ea673689a69c1fc6087bbdc4f85b65c5d77647976fb68cc5924f9bf82886ec45"
    end
  end

  def install
    if OS.mac? && Hardware::CPU.arm?
      bin.install "photools-darwin-arm64" => "photools"
    elsif OS.mac? && Hardware::CPU.intel?
      bin.install "photools-darwin-amd64" => "photools"
    elsif OS.linux? && Hardware::CPU.intel?
      bin.install "photools-linux-amd64" => "photools"
    end

    # 生成并安装 Zsh, Bash, Fish 全功能中文 Shell 自动补全脚本
    (bash_completion/"photools").write Utils.safe_popen_read(bin/"photools", "completion", "bash")
    (zsh_completion/"_photools").write Utils.safe_popen_read(bin/"photools", "completion", "zsh")
    (fish_completion/"photools.fish").write Utils.safe_popen_read(bin/"photools", "completion", "fish")
  end

  def caveats
    <<~EOS
      📸 photools 已成功安装！

      提示：
      1. 核心底层依赖 exiftool 已由 Homebrew 自动装配就绪；
      2. Zsh/Bash/Fish 自动补全脚本已安装至系统补全目录；
      3. 在终端中直接运行 \`photools\` 或 \`photools tui\` 即可开启交互式工作台；
      4. 内置离线高精逆地理编码数据已随包分发。
    EOS
  end

  test do
    assert_match "photools", shell_output("#{bin}/photools --help")
    assert_match "v#{version}", shell_output("#{bin}/photools version")
  end
end
