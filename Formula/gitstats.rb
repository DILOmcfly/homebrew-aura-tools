class Gitstats < Formula
  desc "📊 Quick health check for any Git repository. Commit stats, contributors, branch health."
  homepage "https://github.com/DILOmcfly/gitstats"
  url "https://github.com/DILOmcfly/gitstats/archive/refs/heads/main.tar.gz"
  version "0.1.0"
  license "MIT"

  depends_on "node"

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink Dir["#{libexec}/bin/*"]
  end

  test do
    output = shell_output("#{bin}/gitstats --version")
    assert_match "0.1.0", output
  end
end
