class Entrenous < Formula
  desc "Terminal command for Entre Nous, the end-to-end encrypted shared clipboard"
  homepage "https://entrenous.0xdba.dev"
  url "https://github.com/dorianbayart/entre-nous/releases/download/v0.1.63/entrenous-cli.tgz"
  sha256 "b5798e4dc96071d5ceb9bd86ce630cdee9369f5bd83a60ff0e57191ba5595ee8"
  license "AGPL-3.0-or-later"

  livecheck do
    url :stable
    strategy :github_latest
  end

  depends_on "node"

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink libexec.glob("bin/*")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/entrenous --version")
  end
end
