class Ori < Formula
  desc "CLI for running coding agents and building declarative agents"
  homepage "https://github.com/OpenRouterIncubator/ori"
  version "0.20.3+9e38eb1"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/OpenRouterLabs/ori-releases/releases/download/cli-0.20.3-9e38eb1/ori-darwin-arm64"
      sha256 "a5bcd3adfda1891b72455811c37056e4b023ff819d430130c11cc145d1a27e2a"
    else
      url "https://github.com/OpenRouterLabs/ori-releases/releases/download/cli-0.20.3-9e38eb1/ori-darwin-x64"
      sha256 "c1d24c70311b3c689c837088cf611e832aa1a8e2f10870fca9a41a6b802c66d6"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/OpenRouterLabs/ori-releases/releases/download/cli-0.20.3-9e38eb1/ori-linux-arm64"
      sha256 "1acc75ab0568a5ea7458970ef41d97136449c8e8e17af552f57495afd3a445a8"
    else
      url "https://github.com/OpenRouterLabs/ori-releases/releases/download/cli-0.20.3-9e38eb1/ori-linux-x64"
      sha256 "01111f9f25339d41bd1042ce47b6996a2d482375c331bfe5a6b1824c98f51c4f"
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
