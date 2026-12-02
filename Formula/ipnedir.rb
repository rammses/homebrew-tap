class Ipnedir < Formula
  desc "Network interface reports and live traffic dashboard"
  homepage "https://github.com/rammses/ipnedir"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/rammses/ipnedir/releases/download/v0.2.2/ipnedir-aarch64-apple-darwin.tar.gz"
      sha256 "fd8ea7f7628bb1297be59d7250b309ca1097511d8abef6846485ac5f8cf7cd20"
    end
    on_intel do
      url "https://github.com/rammses/ipnedir/releases/download/v0.2.2/ipnedir-x86_64-apple-darwin.tar.gz"
      sha256 "9ae821d2f71cdb931eba423e49c003da556c522caf42838faa13db90eda2c4d2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/rammses/ipnedir/releases/download/v0.2.2/ipnedir-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "079b9c7c49621a95c39ba766ac2c74c7944c74a45aeda8923a9322e0a3676c0e"
    end
    on_intel do
      url "https://github.com/rammses/ipnedir/releases/download/v0.2.2/ipnedir-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "4d4f312695971aea9414a858782a90b9742c54d829ca68b9c728ce71b4b492d4"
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
