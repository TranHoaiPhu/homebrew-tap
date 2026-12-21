class Cachescope < Formula
  desc "Offline prompt cache analyzer and 5m vs 1h TTL simulator for coding agents"
  homepage "https://github.com/TranHoaiPhu/cachescope"
  url "https://registry.npmjs.org/cachescope/-/cachescope-0.2.0.tgz"
  sha256 "4855617b5ad3ed9ad562351c272affb83042f8387bdaf7cfb01c03884a1baa83"
  license "MIT"

  depends_on "node"

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink Dir["#{libexec}/bin/*"]
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cachescope --version")
  end
end
