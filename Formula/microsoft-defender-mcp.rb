class MicrosoftDefenderMcp < Formula
  desc "MCP server for Microsoft Defender XDR and Defender for Endpoint"
  homepage "https://github.com/bitbytelabio/microsoft-defender-mcp"
  license "MIT"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "https://github.com/bitbytelabio/microsoft-defender-mcp/releases/download/v3.1.0/microsoft-defender-mcp-server-3.1.0-aarch64-apple-darwin.tar.gz"
      sha256 "c6c4d8442a1bde3095979e40c42fdc71c07a4367dd9bb6ac2d83f40bb79c60d8"
    end
    on_intel do
      url "https://github.com/bitbytelabio/microsoft-defender-mcp/releases/download/v3.1.0/microsoft-defender-mcp-server-3.1.0-x86_64-apple-darwin.tar.gz"
      sha256 "03cdc350cc4a44a9e3cfc164812b4b25c5b91f2ad3de43405bac79cb166d9c16"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/bitbytelabio/microsoft-defender-mcp/releases/download/v3.1.0/microsoft-defender-mcp-server-3.1.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "4ab93fe07fe4fd6bc7b9105a490942ff39bbf4f52472b9d29a60bda32da14912"
    end
    on_intel do
      url "https://github.com/bitbytelabio/microsoft-defender-mcp/releases/download/v3.1.0/microsoft-defender-mcp-server-3.1.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "7b6d11501d2467bcb5502812a8e3910be1b99f802aa4027fb6c14a502778d885"
    end
  end

  def install
    bin.install "microsoft-defender-mcp-server"
  end

  def caveats
    <<~EOS
      Speaks MCP 2026-07-28 only. Set AZURE_TENANT_ID, AZURE_CLIENT_ID and
      AZURE_CLIENT_SECRET (or pass --auth-mode user), then register
        #{opt_bin}/microsoft-defender-mcp-server
      with your MCP client. Configuration:
        https://github.com/bitbytelabio/microsoft-defender-mcp#configuration
    EOS
  end

  test do
    assert_equal "microsoft-defender-mcp-server #{version}",
                 shell_output("#{bin}/microsoft-defender-mcp-server --version").strip
  end
end
