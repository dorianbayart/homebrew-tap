cask "brasseur" do
  version "1.6.0"
  sha256 "fb8e757c3395ca8815cd77b37226161faa7bc2ab1eb027d92113942250a5a065"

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
