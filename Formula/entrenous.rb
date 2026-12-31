class Entrenous < Formula
  desc "Terminal command for Entre Nous, the end-to-end encrypted shared clipboard"
  homepage "https://entrenous.0xdba.dev"
  url "https://github.com/dorianbayart/entre-nous/releases/download/v0.1.76/entrenous-cli.tgz"
  sha256 "1c23136d6d808925de526b19e8ff125db0e534dd53c4a7806701c793047b1a0a"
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
