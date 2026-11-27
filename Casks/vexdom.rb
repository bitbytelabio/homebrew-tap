cask "vexdom" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.11.0"
  sha256 arm:   "8a42a5a571717085e95c50d817080bad8071c9ac7e4d6a14fc788e7d323747a8",
         intel: "26c9edd69e1defc36a15fceb27e00b25aa209543431f2fb5be67b14a8abb6906"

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
