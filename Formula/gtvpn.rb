class Gtvpn < Formula
  desc "Command-line Georgia Tech VPN client, via openconnect"
  homepage "https://github.com/nikhilweee/gtvpn"
  url "https://github.com/nikhilweee/gtvpn/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "85274259a6236fc65b5733bd5257d9f1b39b8e24afbe51a3d574e21905979bef"
  license "MIT"

  depends_on :macos
  depends_on "openconnect"

  def install
    bin.install "gtvpn"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/gtvpn --version")
  end
end
