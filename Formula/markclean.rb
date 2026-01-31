class Markclean < Formula
  desc "🧹 Sanitize and fix messy Markdown. Pipe-friendly, composable, zero-nonsense."
  homepage "https://github.com/DILOmcfly/markclean"
  url "https://github.com/DILOmcfly/markclean/archive/refs/heads/main.tar.gz"
  version "0.1.0"
  license "MIT"

  depends_on "node"

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink Dir["#{libexec}/bin/*"]
  end

  test do
    output = pipe_output("#{bin}/markclean", "####Title\n\n<strong>bold</strong>\n")
    assert_match "# Title", output
    assert_match "**bold**", output
  end
end
