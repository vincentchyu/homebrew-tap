class Photools < Formula
  desc "Turn GPX tracks into GPS-tagged, location-aware photo libraries with offline geocoding"
  homepage "https://github.com/vincentchyu/photools"
  version "0.0.3"
  license "MIT"

  depends_on "exiftool"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/vincentchyu/photools/releases/download/v0.0.3/photools-darwin-arm64"
      sha256 "a92dd876ea56a9b5fa02ffbfb91fba706a8b6634a3d32b1a48e0d1a0cb6124a5"
    else
      url "https://github.com/vincentchyu/photools/releases/download/v0.0.3/photools-darwin-amd64"
      sha256 "544ad0c6856ec6199b70902ba686b642cebc5a91812c8c5fca0e6c8e0f73a786"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/vincentchyu/photools/releases/download/v0.0.3/photools-linux-amd64"
      sha256 "60ed1eb8c73b3f47e5d3b6a8de32bf6f42b3fc0fa622899727179c3e3b61ab82"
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
