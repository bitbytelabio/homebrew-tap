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
      url "https://github.com/bitbytelabio/raijin/releases/download/v3.2.0/raijin-cli-3.2.0-aarch64-apple-darwin.tar.gz"
      sha256 "6cf5e13da1bb25f317dd65fd32677122e9dc0522e3e952cb27dfeaded8caec5b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/bitbytelabio/raijin/releases/download/v3.2.0/raijin-cli-3.2.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "83281cfbbe9b225a4ab248909e34c616c0645caabe5c3022fd8a6b4f1f483ab3"
    end
    on_intel do
      url "https://github.com/bitbytelabio/raijin/releases/download/v3.2.0/raijin-cli-3.2.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "a5b625620093e62d1b6110489a4329869deed74ffa501e25beaaf0e4a84a2665"
    end
  end

  resource "jar" do
    url "https://github.com/bitbytelabio/raijin/releases/download/v3.2.0/raijin-3.2.0.jar"
    sha256 "91700f959f324130537625b4a4dab27f1f88083f28492b94666778df76f36f66"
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
