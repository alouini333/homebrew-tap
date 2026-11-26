class Peekfetch < Formula
  desc "Fast, dependency-free system info tool (neofetch alternative)"
  homepage "https://github.com/alouini333/peekfetch"
  url "https://github.com/alouini333/peekfetch/archive/refs/tags/v0.1.1.tar.gz"
  sha256 "73c457c58a89c22cf02fe52564604036d214acb2cfd9f9c486e62b8bfe3ed969"
  license "MIT"

  depends_on "node"

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink libexec.glob("bin/*")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/peekfetch --version")
    assert_match "Kernel:", shell_output("#{bin}/peekfetch --stdout -m kernel")
  end
end
