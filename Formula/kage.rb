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
      url "https://github.com/bitbytelabio/kage/releases/download/v4.1.0/kage-4.1.0-aarch64-apple-darwin.tar.gz"
      sha256 "8d6332118114427639e815c131b6b9f93fc5a4134270f20e4d18e3c2d1d70b4d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/bitbytelabio/kage/releases/download/v4.1.0/kage-4.1.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "4a879f18785ba783067b98a73f4e5b556445295573d4fdf418abbba4347445fa"
    end
    on_intel do
      url "https://github.com/bitbytelabio/kage/releases/download/v4.1.0/kage-4.1.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "c059ef6a16d22a1406a1ba8581651902bb585ccb9ed4406fae2c93f68e4062f2"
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
