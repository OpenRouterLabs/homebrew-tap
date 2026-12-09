class Ori < Formula
  desc "CLI for running coding agents and building declarative agents"
  homepage "https://github.com/OpenRouterIncubator/ori"
  version "0.18.2+85d3de6"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/OpenRouterLabs/ori-releases/releases/download/cli-0.18.2-85d3de6/ori-darwin-arm64"
      sha256 "554289adc27a8c30b9b8aa6b9474fe4dbacd556bd0528d3bfb2d4c487c90884b"
    else
      url "https://github.com/OpenRouterLabs/ori-releases/releases/download/cli-0.18.2-85d3de6/ori-darwin-x64"
      sha256 "85b6f70b5fd2ac90f463d02dbdd8d1f89f4001b0c94a8cfa74f8af7dcb5285c2"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/OpenRouterLabs/ori-releases/releases/download/cli-0.18.2-85d3de6/ori-linux-arm64"
      sha256 "58f7dd726e4f62ef2a3bf5d541e8a36bb556525d623bc35172d9710d86063194"
    else
      url "https://github.com/OpenRouterLabs/ori-releases/releases/download/cli-0.18.2-85d3de6/ori-linux-x64"
      sha256 "93888e6c1b0319f911feae34d1aaed516b98c208814c9ce2829b2486b816eee1"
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
