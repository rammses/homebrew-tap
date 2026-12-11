class Ipnedir < Formula
  desc "Network interface reports and live traffic dashboard"
  homepage "https://github.com/rammses/ipnedir"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/rammses/ipnedir/releases/download/v0.2.4/ipnedir-aarch64-apple-darwin.tar.gz"
      sha256 "ec391e8ddc0f5905982f6ba23a4b181d782bb9f090c9bc3437c124e452b51559"
    end
    on_intel do
      url "https://github.com/rammses/ipnedir/releases/download/v0.2.4/ipnedir-x86_64-apple-darwin.tar.gz"
      sha256 "1e001111a44db7cc0a14d8a16e7fd206b78db61b027ab959642cd89263e1a3a6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/rammses/ipnedir/releases/download/v0.2.4/ipnedir-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "29964561ad8879d41c466b3dd1a25f340f6a9acb5d1988121ebe7bb890920a58"
    end
    on_intel do
      url "https://github.com/rammses/ipnedir/releases/download/v0.2.4/ipnedir-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "fbfaf65864ae9671574ce1a39901bc3f4c97acca571551188438a9715295b8b5"
    end
  end

  def install
    bin.install "ipnedir"
  end

  test do
    assert_equal "ipnedir #{version}\n", shell_output("#{bin}/ipnedir --version")
    report = shell_output("#{bin}/ipnedir --offline")
    expected = ["pub  4  -  -  -  -  -  -  -  -  -  -", "pub  6  -  -  -  -  -  -  -  -  -  -"]
    assert_equal expected, report.lines.last(2).map(&:strip)
    assert_match "RX", report
    assert_match "TX", report
  end
end
