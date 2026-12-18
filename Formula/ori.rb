class Ori < Formula
  desc "CLI for running coding agents and building declarative agents"
  homepage "https://github.com/OpenRouterIncubator/ori"
  version "0.20.2+02b497e"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/OpenRouterLabs/ori-releases/releases/download/cli-0.20.2-02b497e/ori-darwin-arm64"
      sha256 "ecbecce1e9044e4a2d7f8514021ad6eda6dd50d042335dec1c784001e160d58a"
    else
      url "https://github.com/OpenRouterLabs/ori-releases/releases/download/cli-0.20.2-02b497e/ori-darwin-x64"
      sha256 "76ad8599da89b7e66b94be3e54eabd1acf59552183ae0123ab4682bf3abcdd9e"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/OpenRouterLabs/ori-releases/releases/download/cli-0.20.2-02b497e/ori-linux-arm64"
      sha256 "7beaee15f7f1c84fe43ff42e0c6ede54f66e58f90682e8db0fafec06f5059220"
    else
      url "https://github.com/OpenRouterLabs/ori-releases/releases/download/cli-0.20.2-02b497e/ori-linux-x64"
      sha256 "1ca9d7ac9765df8419fe7675d4c032a170fd81a62f2fad516d78f63671d92d58"
    end
  end

  def install
    os = OS.mac? ? "darwin" : "linux"
    arch = Hardware::CPU.arm? ? "arm64" : "x64"
    binary = "ori-#{os}-#{arch}"
    libexec.install binary => "ori-homebrew"
    chmod 0755, libexec/"ori-homebrew"
    (bin/"ori").write_env_script libexec/"ori-homebrew", ORI_NO_UPDATE_CHECK: "1"
  end

  def caveats
    <<~EOS
      This installation is managed by Homebrew. Upgrade it with:
        brew upgrade ori

      Ori's built-in self-update mechanism is disabled for this installation.
    EOS
  end

  test do
    assert_match "ORI_NO_UPDATE_CHECK", (bin/"ori").read
    assert_match version.to_s, shell_output("#{bin}/ori --version")
  end
end
