class RustConvert < Formula
  desc "Polyglot Rust migration triage, FFI-boundary analyzer, test-integrity guard, and 3-loop differential oracle"
  homepage "https://github.com/TranHoaiPhu/rust-convert"
  url "https://registry.npmjs.org/rust-convert/-/rust-convert-1.0.0.tgz"
  sha256 "2ba7290621803d97f5c38b0eafb9043f40b2b43c66a7e5dc20863876c6e0d910"
  license "MIT"

  depends_on "node"

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink Dir["#{libexec}/bin/*"]
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rust-convert --version")
  end
end
