class BgpLinkManager < Formula
  desc "TUI-based BGP configuration and state manager for multi-vendor routers"
  homepage "https://github.com/rammses/bgp-display"
  version "0.7.0"

  on_macos do
    on_arm do
      url "https://github.com/rammses/bgp-display/releases/download/v0.7.0/bgp-link-manager-aarch64-apple-darwin.tar.gz"
      sha256 "fd21ab95144c273c4f3431fb2301715913d027ddbdd6f1757bcf61225ace6269"
    end
    on_intel do
      url "https://github.com/rammses/bgp-display/releases/download/v0.7.0/bgp-link-manager-x86_64-apple-darwin.tar.gz"
      sha256 "8c131b5ff4d5a7ca30a48b4776da5c540eb04ea7b3955ef336bc83f805a7924c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/rammses/bgp-display/releases/download/v0.7.0/bgp-link-manager-aarch64-linux-gnu.tar.gz"
      sha256 "19394d547691aec1f15f8970ddf51d90eb9a419337025a3becc3700c0e614dfe"
    end
    on_intel do
      url "https://github.com/rammses/bgp-display/releases/download/v0.7.0/bgp-link-manager-x86_64-linux-gnu.tar.gz"
      sha256 "2647b3e86de42b015519696d1add1d7bc25c2b341d210705fc3972c04d172ebd"
    end
  end

  def install
    bin.install "bgp-link-manager"
  end

  test do
    assert_predicate bin/"bgp-link-manager", :executable?
  end
end
