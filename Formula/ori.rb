class Ori < Formula
  desc "CLI for running coding agents and building declarative agents"
  homepage "https://github.com/OpenRouterIncubator/ori"
  version "0.20.5+7dddde5b"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/OpenRouterLabs/ori-releases/releases/download/cli-0.20.5-7dddde5b/ori-darwin-arm64"
      sha256 "10a31665930ce4709c20ff7b52009a5a3f016460fabda239ff331b11e0174ce8"
    else
      url "https://github.com/OpenRouterLabs/ori-releases/releases/download/cli-0.20.5-7dddde5b/ori-darwin-x64"
      sha256 "f20749bfe6b9814b19910db1d57b244544ab17a8d1c07440f7560de13f438c82"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/OpenRouterLabs/ori-releases/releases/download/cli-0.20.5-7dddde5b/ori-linux-arm64"
      sha256 "28f4f8f0d36c28953177f87e59a42bd34deac9f6fe79902eedf72193203eba2e"
    else
      url "https://github.com/OpenRouterLabs/ori-releases/releases/download/cli-0.20.5-7dddde5b/ori-linux-x64"
      sha256 "bd5adbc1a3334ef7d959a5ea322740efe95988847c6f1269c4811bf435e0eee5"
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
