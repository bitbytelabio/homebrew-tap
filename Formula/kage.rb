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
      url "https://github.com/bitbytelabio/kage/releases/download/v4.0.0/kage-4.0.0-aarch64-apple-darwin.tar.gz"
      sha256 "522fae5de7859ffb6e79727eff4a9df2a3eb7c4c42cf4beed3f4475d01ff7dd1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/bitbytelabio/kage/releases/download/v4.0.0/kage-4.0.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "0b4cad6261fdccd1a917d928f706e906efd8c8581389b830e19b856f724a879f"
    end
    on_intel do
      url "https://github.com/bitbytelabio/kage/releases/download/v4.0.0/kage-4.0.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "8c3196a7742b6d07db4e3c4d37b014ed0e41fb1da826dbd4aa02fcc03883eb9e"
    end
  end

  def install
    bin.install "kage", "kaged"
    generate_completions_from_executable(bin/"kage", "completions")
  end

  test do
    assert_equal "kage #{version}", shell_output("#{bin}/kage --version").strip
    assert_path_exists bin/"kaged"
  end
end
