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
      url "https://github.com/bitbytelabio/kage/releases/download/v3.1.0/kage-3.1.0-aarch64-apple-darwin.tar.gz"
      sha256 "3905925dd4ea4a67066ca42fc1ff2ad33483cd9e0fe8549bea24803730eaec4c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/bitbytelabio/kage/releases/download/v3.1.0/kage-3.1.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "ea29134df42a79eca5130b54f7582159f9ab3e0256cedc9399e88d6c1ed875af"
    end
    on_intel do
      url "https://github.com/bitbytelabio/kage/releases/download/v3.1.0/kage-3.1.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "aacad2f2894bd175fcc2c80cf7c9753ffe0eb82c466d15a7c53cc98976bf87d4"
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
