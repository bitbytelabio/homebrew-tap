class Raijin < Formula
  desc "MCP server and CLI that let AI agents drive Burp Suite"
  homepage "https://github.com/bitbytelabio/raijin"
  license "AGPL-3.0-only"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/bitbytelabio/raijin/releases/download/v3.1.0/raijin-cli-3.1.0-aarch64-apple-darwin.tar.gz"
      sha256 "86a8cc9164269540a736567b9c34d56fda6e9a4da2572235576551d6bb8c3d25"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/bitbytelabio/raijin/releases/download/v3.1.0/raijin-cli-3.1.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "336c7ac222f74d6e43641647e393a0dbfefd4f17d048a916c87baba3259a9b33"
    end
    on_intel do
      url "https://github.com/bitbytelabio/raijin/releases/download/v3.1.0/raijin-cli-3.1.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "b5b0b71c87c6adbafcacb02033d4383cb91834376a454d7c35525c1d737d94ad"
    end
  end

  resource "jar" do
    url "https://github.com/bitbytelabio/raijin/releases/download/v3.1.0/raijin-3.1.0.jar"
    sha256 "e02668d49dfa2f4e89a5448eba5bc3f18721525921276ccf6cb1fc50921abd4b"
  end

  def install
    libexec.install "raijin"
    resource("jar").stage { libexec.install "raijin-#{version}.jar" => "raijin.jar" }
    bin.install_symlink libexec/"raijin"
  end

  def caveats
    <<~EOS
      Raijin runs inside Burp Suite 2026.2 or newer (Java 25+):
        brew install --cask burp-suite

      `raijin up` loads the extension itself. To add it in Burp by hand
      (Extensions > Installed > Add > Java), select:
        #{opt_libexec}/raijin.jar

      Upgrade with `brew upgrade raijin`, not `raijin update`.
    EOS
  end

  test do
    assert_equal "raijin #{version}", shell_output("#{bin}/raijin --version").strip
    assert_path_exists libexec/"raijin.jar"
  end
end
