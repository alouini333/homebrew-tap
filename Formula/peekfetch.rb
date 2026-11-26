class Peekfetch < Formula
  desc "Fast, dependency-free system info tool (neofetch alternative)"
  homepage "https://github.com/alouini333/peekfetch"
  url "https://github.com/alouini333/peekfetch/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "f2c279478348817099ee486869acf79dba4831a625c45b5c546bff486fc404e4"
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
