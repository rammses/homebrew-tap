class BgpLinkManager < Formula
  desc "TUI-based BGP configuration and state manager for multi-vendor routers"
  homepage "https://github.com/rammses/bgp-display"
  version "0.6.0"

  on_macos do
    on_arm do
      url "https://github.com/rammses/bgp-display/releases/download/v0.6.0/bgp-link-manager-aarch64-apple-darwin.tar.gz"
      sha256 "7e80d4243f07a55316fc1330767aefd59b3a7193a094b1f72cdd3056ddff246d"
    end
    on_intel do
      url "https://github.com/rammses/bgp-display/releases/download/v0.6.0/bgp-link-manager-x86_64-apple-darwin.tar.gz"
      sha256 "7ad9c30ddea1d507995a2959e3a0fc4a38b8eb6996651f46cc0c2d7d132569b6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/rammses/bgp-display/releases/download/v0.6.0/bgp-link-manager-aarch64-linux-gnu.tar.gz"
      sha256 "e338d3013ba509763cd092396e9a887033b91da5468621a7124f3c43ba94bb8f"
    end
    on_intel do
      url "https://github.com/rammses/bgp-display/releases/download/v0.6.0/bgp-link-manager-x86_64-linux-gnu.tar.gz"
      sha256 "19dd655979e835316c55dfcf923fae753122345eedd3531e2c30af591eb7cf4b"
    end
  end

  def install
    bin.install "bgp-link-manager"
  end

  test do
    assert_predicate bin/"bgp-link-manager", :executable?
  end
end
