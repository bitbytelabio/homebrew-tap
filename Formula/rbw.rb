class Rbw < Formula
  desc "Unofficial Bitwarden and Vaultwarden CLI with agent, Touch ID, FIDO2 and MCP"
  homepage "https://github.com/nguyenthdat/rbw"
  license "MIT"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "https://github.com/nguyenthdat/rbw/releases/download/v1.16.1/rbw-aarch64-apple-darwin.tar.gz"
      sha256 "bc39d1e8fe1a0131833f1127a725bdc63c60228016a9eec775e8cbea4ae0bcfd"
    end
    on_intel do
      url "https://github.com/nguyenthdat/rbw/releases/download/v1.16.1/rbw-x86_64-apple-darwin.tar.gz"
      sha256 "5b2cb14d4f421b82f5d227b7a56fe16737a1c5f9ff12140c44d2c32aba76a5e9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/nguyenthdat/rbw/releases/download/v1.16.1/rbw-aarch64-unknown-linux-musl.tar.gz"
      sha256 "8d41f88675bbc313e5ec545226df640d10a5f15096a9455643054e57f0050352"
    end
    on_intel do
      url "https://github.com/nguyenthdat/rbw/releases/download/v1.16.1/rbw-x86_64-unknown-linux-musl.tar.gz"
      sha256 "51365435c0721be70ed5fd0816f2f4b3dceaf772a7729ec51e686da68b59fa9f"
    end
  end

  def install
    bin.install "rbw", "rbw-agent"
    bash_completion.install "completion/bash" => "rbw"
    zsh_completion.install "completion/zsh" => "_rbw"
    fish_completion.install "completion/fish" => "rbw.fish"
  end

  def caveats
    <<~EOS
      Master password prompts need pinentry. On macOS:
        brew install pinentry-mac
        rbw config set pinentry pinentry-mac

      Upgrade with `brew upgrade rbw`; `rbw self update` refuses Homebrew installs.
    EOS
  end

  test do
    assert_equal "rbw #{version}", shell_output("#{bin}/rbw --version").strip
    assert_match "managed by Homebrew", shell_output("#{bin}/rbw self update 2>&1", 1)
  end
end
