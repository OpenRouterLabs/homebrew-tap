class Ori < Formula
  desc "CLI for running coding agents and building declarative agents"
  homepage "https://github.com/OpenRouterIncubator/ori"
  version "0.18.0+6c7a625"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/OpenRouterLabs/ori-releases/releases/download/cli-0.18.0-6c7a625/ori-darwin-arm64"
      sha256 "fec983a2d81f9d3cd03e1a2c95e6471c53b9cccf7c652516cdb4b8725461f981"
    else
      url "https://github.com/OpenRouterLabs/ori-releases/releases/download/cli-0.18.0-6c7a625/ori-darwin-x64"
      sha256 "7998f89f9082da4d368254dbae39bba2b6033bd619085105096a0afad51c3594"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/OpenRouterLabs/ori-releases/releases/download/cli-0.18.0-6c7a625/ori-linux-arm64"
      sha256 "69e23426c4f5f800c05853006a5b4eec3f2450891fbd08890d6a881461b6d683"
    else
      url "https://github.com/OpenRouterLabs/ori-releases/releases/download/cli-0.18.0-6c7a625/ori-linux-x64"
      sha256 "b9bad60eaf8be08f8e38addcc37c2f1a88a198d00b54e1b7a120400ef4da5525"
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
