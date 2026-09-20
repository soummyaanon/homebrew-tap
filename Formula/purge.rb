class Purge < Formula
  desc "Reclaim the regenerable junk on your Mac: build output, caches, Xcode, agents"
  homepage "https://purge.bixai.dev/"
  url "https://registry.npmjs.org/purge-cli/-/purge-cli-0.9.0.tgz"
  sha256 "16471b7b061fc06e4adb1b036a7e6328533df11bb1d24dfb752b3d60870efb28"
  license "MIT"

  depends_on :macos
  depends_on "node"

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink Dir["#{libexec}/bin/*"]
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/purge-cli --version")
  end
end
