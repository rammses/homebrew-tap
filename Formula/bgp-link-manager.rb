class BgpLinkManager < Formula
  desc "TUI-based BGP configuration and state manager for multi-vendor routers"
  homepage "https://github.com/rammses/bgp-display"
  version "0.5.0"

  on_macos do
    on_arm do
      url "https://github.com/rammses/bgp-display/releases/download/v0.5.0/bgp-link-manager-aarch64-apple-darwin.tar.gz"
      sha256 "e45add77c6f8cf77de5d0a5bccdd59b32bd3078d8355fc1d70853bc296999ff6"
    end
    on_intel do
      url "https://github.com/rammses/bgp-display/releases/download/v0.5.0/bgp-link-manager-x86_64-apple-darwin.tar.gz"
      sha256 "1a329599ff124bcd77a19b645dcb3c39200ff930d6c8b74cfcdec35f7bb1e711"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/rammses/bgp-display/releases/download/v0.5.0/bgp-link-manager-aarch64-linux-gnu.tar.gz"
      sha256 "e2adf725dc3275a5034288771a5936652e6022a06ffce2ba48a2c7455800d14e"
    end
    on_intel do
      url "https://github.com/rammses/bgp-display/releases/download/v0.5.0/bgp-link-manager-x86_64-linux-gnu.tar.gz"
      sha256 "1c004bfeaef4ab46c27cf2b0ba564482ea169c996ca9b23a962ede59842b5ed5"
    end
  end

  def install
    bin.install "bgp-link-manager"
  end

  test do
    assert_predicate bin/"bgp-link-manager", :executable?
  end
end
