class Ori < Formula
  desc "CLI for running coding agents and building declarative agents"
  homepage "https://github.com/OpenRouterIncubator/ori"
  version "0.17.5+acfcfe1"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/OpenRouterLabs/ori-releases/releases/download/cli-0.17.5-acfcfe1/ori-darwin-arm64"
      sha256 "7081e42a6b3848a87d95ef40e356e9f1579aa91489a7cbd4c254f02d14214e49"
    else
      url "https://github.com/OpenRouterLabs/ori-releases/releases/download/cli-0.17.5-acfcfe1/ori-darwin-x64"
      sha256 "5859c2f884a0db16385d769ec7815629c5fd3c4be52b601996f2cc4834a95d2c"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/OpenRouterLabs/ori-releases/releases/download/cli-0.17.5-acfcfe1/ori-linux-arm64"
      sha256 "4bc33ab1b549e1a3c7ecaff30972e4ab709150e2b82918453a1aa48788e4cdc3"
    else
      url "https://github.com/OpenRouterLabs/ori-releases/releases/download/cli-0.17.5-acfcfe1/ori-linux-x64"
      sha256 "7bb38cc0f11b2e6ee4b9d36a894fec5f0dff1342bb47d41cb3a7b9451d0e4eb7"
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
