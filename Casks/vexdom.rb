cask "vexdom" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.11.2"
  sha256 arm:   "f6802a18513abfa6d1d9d4fe25c371d11defb31f62071eeb6b7df1b5506ef9a8",
         intel: "26a99545c88c3b5a03169e13c86cb5658eddb70b6545c8f59c68e20423cc0c9a"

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
