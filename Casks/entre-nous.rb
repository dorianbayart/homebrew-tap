cask "entre-nous" do
  version "0.1.64"
  sha256 "959376a6d0397b7f18c7997ca163bad5040ddedc0a521a61518eddaa41daac02"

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
