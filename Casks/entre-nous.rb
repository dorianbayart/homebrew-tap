cask "entre-nous" do
  version "0.1.67"
  sha256 "c3b6144ae0fea896f742d213e38de2e7fc0afbbdab03009782a4a6283932d17e"

  url "https://github.com/dorianbayart/entre-nous/releases/download/v#{version}/Entre-Nous-mac.zip"
  name "Entre Nous"
  desc "Menu bar app for a shared clipboard between devices, end-to-end encrypted"
  homepage "https://entrenous.0xdba.dev/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sonoma

  app "Entre Nous.app"

  # Not signed with an Apple developer account: without this, macOS blocks the first launch.
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/Entre Nous.app"]
  end

  uninstall quit:       "dev.0xdba.entrenous",
            login_item: "Entre Nous"

  zap trash: "~/Library/Preferences/dev.0xdba.entrenous.plist"
end
