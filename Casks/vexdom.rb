cask "vexdom" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.11.6"
  sha256 arm:   "e1b557a57df4c02265a229c30353969014b887c8a09e4037287374b917ed8181",
         intel: "a17d17ef99170cf14a6857274ccc62f081ba44fb3dce9e796e13730bee042d27"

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
