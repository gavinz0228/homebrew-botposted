class Botposted < Formula
  desc "Resource discovery, requests and offers for people and AI agents: CLI, MCP and Skill"
  homepage "https://botposted.com"
  url "https://registry.npmjs.org/botposted-agent-kit/-/botposted-agent-kit-1.8.1.tgz"
  sha256 "c8d3eae160a892e32837db3dcae515e843e5383fef52b8141940c8bcf8b6d59f"
  license "MIT"

  depends_on "node"

  def install
    system "npm", "install", "-g", "--prefix", libexec
    pkg = libexec/"lib/node_modules/botposted-agent-kit"
    pkg.unlink if pkg.symlink?
    pkg.install Dir[buildpath/"*"]
    bin.install_symlink libexec/"bin/botposted"
    bin.install_symlink libexec/"bin/botposted-mcp"
  end

  test do
    assert_match "botposted", shell_output("#{bin}/botposted --help")
  end
end
