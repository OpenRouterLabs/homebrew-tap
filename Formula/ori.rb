class Ori < Formula
  desc "CLI for running coding agents and building declarative agents"
  homepage "https://github.com/OpenRouterIncubator/ori"
  version "0.18.1+f6bb7e8"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/OpenRouterLabs/ori-releases/releases/download/cli-0.18.1-f6bb7e8/ori-darwin-arm64"
      sha256 "41c6d9559e7567316325d4a1092bdec2383a11a9329eadabac333afaaf2f0a69"
    else
      url "https://github.com/OpenRouterLabs/ori-releases/releases/download/cli-0.18.1-f6bb7e8/ori-darwin-x64"
      sha256 "a2ef43b97e4fb5cde35b7567d3b2f07e750361c343fc3fc56b5784ab8c314a45"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/OpenRouterLabs/ori-releases/releases/download/cli-0.18.1-f6bb7e8/ori-linux-arm64"
      sha256 "5b99d7cca2c28c8154c68aef85c6c6f963a0bfba21fc7991960a9fd8d2382f2d"
    else
      url "https://github.com/OpenRouterLabs/ori-releases/releases/download/cli-0.18.1-f6bb7e8/ori-linux-x64"
      sha256 "b38f9e05b689598eb2abde0f7f2766523e661836ad629143593c143c86acbb4c"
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
