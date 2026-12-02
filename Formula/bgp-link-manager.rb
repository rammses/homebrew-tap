class BgpLinkManager < Formula
  desc "TUI-based BGP configuration and state manager for multi-vendor routers"
  homepage "https://github.com/rammses/bgp-display"
  version "0.6.1"

  on_macos do
    on_arm do
      url "https://github.com/rammses/bgp-display/releases/download/v0.6.1/bgp-link-manager-aarch64-apple-darwin.tar.gz"
      sha256 "528612726e54282be3444f56fb432c6f92c5ede746698ebf687931e7bd178d91"
    end
    on_intel do
      url "https://github.com/rammses/bgp-display/releases/download/v0.6.1/bgp-link-manager-x86_64-apple-darwin.tar.gz"
      sha256 "4bf18f69be639038ac0024fd96cdff07cb0420d04dbf4697fe20321a94747589"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/rammses/bgp-display/releases/download/v0.6.1/bgp-link-manager-aarch64-linux-gnu.tar.gz"
      sha256 "64c1463ccfae164b905d37e9b20872cb0696228e6e305d6188065f11eaf60c4b"
    end
    on_intel do
      url "https://github.com/rammses/bgp-display/releases/download/v0.6.1/bgp-link-manager-x86_64-linux-gnu.tar.gz"
      sha256 "602c2432de2d915026b3173e51d10a252ccd7f296209d5642d1606b6a723a3a4"
    end
  end

  def install
    bin.install "bgp-link-manager"
  end

  test do
    assert_predicate bin/"bgp-link-manager", :executable?
  end
end
