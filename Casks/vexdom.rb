cask "vexdom" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.11.1"
  sha256 arm:   "d6b3f62cb0796e1c3ca0f955750f5d415f881f7acce1b5bb1956d0d6c7acc152",
         intel: "5c31c726b5cd9cea7c92301b7a30a591fa68bcc9c2c519fddffd79377217b483"

  url "https://github.com/bitbytelabio/vexdom/releases/download/v#{version}/Vexdom-#{version}-#{arch}-apple-darwin.dmg"
  name "Vexdom"
  desc "Drive your real browser from AI agents"
  homepage "https://github.com/bitbytelabio/vexdom"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :sonoma

  app "Vexdom.app"
  binary "#{appdir}/Vexdom.app/Contents/MacOS/vexdom"

  # Ad-hoc signed (no Developer ID): Gatekeeper rejects a quarantined copy.
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/Vexdom.app"]
  end

  uninstall quit: "com.vexdom.desktop"

  caveats <<~EOS
    Run `vexdom setup` to add the extension to your browser and pair it.
  EOS
end
