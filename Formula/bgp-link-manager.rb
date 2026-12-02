class BgpLinkManager < Formula
  desc "TUI-based BGP configuration and state manager for multi-vendor routers"
  homepage "https://github.com/rammses/bgp-display"
  version "0.6.2"

  on_macos do
    on_arm do
      url "https://github.com/rammses/bgp-display/releases/download/v0.6.2/bgp-link-manager-aarch64-apple-darwin.tar.gz"
      sha256 "8b26cb2a71f5c3a92e80b6879693104574b6d5bddc46d2313d124c17894a78af"
    end
    on_intel do
      url "https://github.com/rammses/bgp-display/releases/download/v0.6.2/bgp-link-manager-x86_64-apple-darwin.tar.gz"
      sha256 "a8e7e8f5c5a2e264ddc20b900083de36a29aa0f4aad7692747aea608c93fc313"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/rammses/bgp-display/releases/download/v0.6.2/bgp-link-manager-aarch64-linux-gnu.tar.gz"
      sha256 "5031af75e5a81eb6f9ece0a621e01141940344460059d96cd17abf17095d739c"
    end
    on_intel do
      url "https://github.com/rammses/bgp-display/releases/download/v0.6.2/bgp-link-manager-x86_64-linux-gnu.tar.gz"
      sha256 "a0c5d330c382581c68c99c5f604e7b33658d6d235bae9a05831236b533466df4"
    end
  end

  def install
    bin.install "bgp-link-manager"
  end

  test do
    assert_predicate bin/"bgp-link-manager", :executable?
  end
end
