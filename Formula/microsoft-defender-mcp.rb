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
      url "https://github.com/bitbytelabio/microsoft-defender-mcp/releases/download/v3.0.0/microsoft-defender-mcp-server-3.0.0-aarch64-apple-darwin.tar.gz"
      sha256 "02ef633290019bdfbb70313a3fddd7d2fba12eecd2e3a1b699ae0e3aae8d13f4"
    end
    on_intel do
      url "https://github.com/bitbytelabio/microsoft-defender-mcp/releases/download/v3.0.0/microsoft-defender-mcp-server-3.0.0-x86_64-apple-darwin.tar.gz"
      sha256 "1df8c14e6b3dd7f2b997e2a4ef6ee2077866056cb1bbc0c9c8e3b2b4f0d65b02"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/bitbytelabio/microsoft-defender-mcp/releases/download/v3.0.0/microsoft-defender-mcp-server-3.0.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "5afc5fcf85196bb086b896fab662a2df24b82c74197c0c1f5be4f0908d98275b"
    end
    on_intel do
      url "https://github.com/bitbytelabio/microsoft-defender-mcp/releases/download/v3.0.0/microsoft-defender-mcp-server-3.0.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "01ef9177a8d41a3a278a7d22da2ab2e9dbcc097ad571d48d389fcc62cb895eee"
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
