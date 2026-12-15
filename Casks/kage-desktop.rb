cask "kage-desktop" do
  version "4.0.0"
  sha256 "30a44e77a55cb8be5de1da77d0b371759fa389d5f1b1992d7051b7aa9afc79f2"

  url "https://github.com/bitbytelabio/kage/releases/download/v#{version}/Kage-#{version}-aarch64-apple-darwin.dmg"
  name "Kage"
  desc "Intercepting proxy and security testing workbench"
  homepage "https://github.com/bitbytelabio/kage"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on :macos

  app "Kage.app"
  binary "#{appdir}/Kage.app/Contents/MacOS/kage"
  binary "#{appdir}/Kage.app/Contents/MacOS/kaged"
  generate_completions_from_executable "Kage.app/Contents/MacOS/kage", "completions",
                                       base_name: "kage"

  # Ad-hoc signed (no Developer ID): Gatekeeper rejects a quarantined copy.
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/Kage.app"]
  end

  uninstall quit: "io.bitbytelab.kage"

  zap trash: [
    "~/.kage",
    "~/Library/Application Support/kage",
  ]

  caveats <<~EOS
    Kage.app ships the kage and kaged CLIs and links them into #{HOMEBREW_PREFIX}/bin;
    uninstall the kage formula first (brew uninstall kage) if it is installed.
  EOS
end
