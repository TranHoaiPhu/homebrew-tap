class Hardenship < Formula
  desc "Defensive source-code security scanner, release-artifact gate, and hardening planner"
  homepage "https://github.com/TranHoaiPhu/hardenship"
  url "https://registry.npmjs.org/hardenship/-/hardenship-1.2.1.tgz"
  sha256 "58aa99b2931c4831c3d81504462799e92874d3905c743f5bba5c5b61a529a136"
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
