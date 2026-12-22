class RustConvert < Formula
  desc "Polyglot Rust migration triage, FFI-boundary analyzer, test-integrity guard, and 3-loop differential oracle"
  homepage "https://github.com/TranHoaiPhu/rust-convert"
  url "https://registry.npmjs.org/rust-convert/-/rust-convert-1.1.0.tgz"
  sha256 "8a1dc547bdedc334feb2d29e60fba6d7b50da525b236ad8d2e22241776f75caf"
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
