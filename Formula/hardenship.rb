class Hardenship < Formula
  desc "Defensive source-code security scanner, release-artifact gate, and hardening planner"
  homepage "https://github.com/TranHoaiPhu/hardenship"
  url "https://registry.npmjs.org/hardenship/-/hardenship-1.1.0.tgz"
  sha256 "7081c12fc85407202aa74c22a9aebd3ed68460f4f03405d002731bdab53e0c85"
  license "MIT"

  depends_on "node"

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink Dir["#{libexec}/bin/*"]
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/hardenship --version")
  end
end
