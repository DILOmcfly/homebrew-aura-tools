class Auraflow < Formula
  desc "🔄 CLI for managing N8N workflows. List, trigger, import/export, watch executions."
  homepage "https://github.com/DILOmcfly/auraflow"
  url "https://github.com/DILOmcfly/auraflow/archive/refs/heads/main.tar.gz"
  version "0.1.0"
  license "MIT"

  depends_on "node"

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink Dir["#{libexec}/bin/*"]
  end

  test do
    output = shell_output("#{bin}/auraflow --version")
    assert_match "0.1.0", output
  end
end
