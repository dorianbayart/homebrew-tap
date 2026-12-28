cask "brasseur" do
  version "1.7.7"
  sha256 "eee2b10c9cf3a9c2e60f1ccf5d9a6d28008ab050a8f5acac0fd17dbab099e4a9"

  url "https://github.com/dorianbayart/brasseur/releases/download/v#{version}/Brasseur-#{version}.zip"
  name "Brasseur"
  desc "Homebrew on autopilot: keeps every package up to date on its own"
  homepage "https://github.com/dorianbayart/brasseur"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :sequoia

  app "Brasseur.app"
  binary "#{appdir}/Brasseur.app/Contents/MacOS/Brasseur", target: "brasseur"

  # Not signed with an Apple developer account: without this, macOS blocks the first launch.
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/Brasseur.app"]
  end

  uninstall quit: "dev.0xdba.Brasseur"

  zap trash: [
    "~/Library/Application Support/Brasseur",
    "~/Library/Caches/dev.0xdba.Brasseur",
    "~/Library/Preferences/dev.0xdba.Brasseur.plist",
  ]
end
