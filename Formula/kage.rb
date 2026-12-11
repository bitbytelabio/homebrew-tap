class Kage < Formula
  desc "CLI-first Burp Suite for agents: HTTP capture and testing toolkit"
  homepage "https://github.com/bitbytelabio/kage"
  license "AGPL-3.0-only"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    depends_on arch: :arm64
    on_arm do
      url "https://github.com/bitbytelabio/kage/releases/download/v3.3.0/kage-3.3.0-aarch64-apple-darwin.tar.gz"
      sha256 "972c9f8da779a8af286b9f1e0b4450e7f619f31708dd8310da660851f26b21a4"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/bitbytelabio/kage/releases/download/v3.3.0/kage-3.3.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "802be31f1996feab07c4743a792ec825183f9c0046081e9135878d6a4774d721"
    end
    on_intel do
      url "https://github.com/bitbytelabio/kage/releases/download/v3.3.0/kage-3.3.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "182be836cd52ccb1eaf739adac3c917caf90817cd3d8ff618533e3062c242d0c"
    end
  end

  def install
    bin.install "kage", "kaged"
  end

  test do
    assert_equal "kage #{version}", shell_output("#{bin}/kage --version").strip
    assert_path_exists bin/"kaged"
  end
end
