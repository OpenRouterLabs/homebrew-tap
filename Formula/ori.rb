class Ori < Formula
  desc "CLI for running coding agents and building declarative agents"
  homepage "https://github.com/OpenRouterIncubator/ori"
  version "0.18.5+eeae653"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/OpenRouterLabs/ori-releases/releases/download/cli-0.18.5-eeae653/ori-darwin-arm64"
      sha256 "9a4b4c7586ea7c89e0b5561189b74c6b9a03fab296c2f77b28d7bb4d906e4b08"
    else
      url "https://github.com/OpenRouterLabs/ori-releases/releases/download/cli-0.18.5-eeae653/ori-darwin-x64"
      sha256 "8a9c08dc37517abb03a88df0d372021f40074def438ea3bfbe7bee7c678dbde6"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/OpenRouterLabs/ori-releases/releases/download/cli-0.18.5-eeae653/ori-linux-arm64"
      sha256 "4c78e94f30aca6ba01c9f3a5e13d386c7785a7e8c77529b023982b8df1d6b957"
    else
      url "https://github.com/OpenRouterLabs/ori-releases/releases/download/cli-0.18.5-eeae653/ori-linux-x64"
      sha256 "c98b92abaf26f28ce8940367d33e7bee705c872f6d9e635ef173a65a1a646d8b"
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
