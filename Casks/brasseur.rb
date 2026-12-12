cask "brasseur" do
  version "1.0.4"
  sha256 "1b554577a208930e2df04b548b631e4856f8f36c22d1e3410586348633e8c843"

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
