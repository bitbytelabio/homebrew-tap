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
      url "https://github.com/nguyenthdat/rbw/releases/download/v1.17.0/rbw-aarch64-apple-darwin.tar.gz"
      sha256 "7c53ab8e15f0b4eb582aeff374ab62e0c34ba504b7be6375bda6b75ebabecdaf"
    end
    on_intel do
      url "https://github.com/nguyenthdat/rbw/releases/download/v1.17.0/rbw-x86_64-apple-darwin.tar.gz"
      sha256 "c643d336544fbeef187fb9415ee3411b67dd97461c6d506da00d17a3c2ba7de8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/nguyenthdat/rbw/releases/download/v1.17.0/rbw-aarch64-unknown-linux-musl.tar.gz"
      sha256 "3c347ef0ba1f5b51747e6ae9ea0619958cc0e5ea586e40fdc287d608027b56bd"
    end
    on_intel do
      url "https://github.com/nguyenthdat/rbw/releases/download/v1.17.0/rbw-x86_64-unknown-linux-musl.tar.gz"
      sha256 "7c2817763f1bca0e248830bb4cb17f0529512e20b6d75f4334946a29321bbc5b"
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
