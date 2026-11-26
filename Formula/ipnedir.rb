class Ipnedir < Formula
  desc "One-shot native network-interface and traffic report"
  homepage "https://github.com/rammses/ipnedir"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/rammses/ipnedir/releases/download/v0.1.0/ipnedir-aarch64-apple-darwin.tar.gz"
      sha256 "f64231c46c33109cc36278453423c2d446c511e1b5e6450e2593c2d4304c22c9"
    end
    on_intel do
      url "https://github.com/rammses/ipnedir/releases/download/v0.1.0/ipnedir-x86_64-apple-darwin.tar.gz"
      sha256 "1d9a2e19e6a7e73816e236a560816007582cfb85d2e590b605d01b949ba76c67"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/rammses/ipnedir/releases/download/v0.1.0/ipnedir-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "0798fd5f5b2c1cddfff04ebffb4cd6c23e779b99b2bf25d760302b8296c7a02e"
    end
    on_intel do
      url "https://github.com/rammses/ipnedir/releases/download/v0.1.0/ipnedir-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "3e3fa058118c5610b17888eee51a8518e7d32f6fcebe1f35131015f963d6153a"
    end
  end

  def install
    bin.install "ipnedir"
  end

  test do
    assert_equal "ipnedir #{version}\n", shell_output("#{bin}/ipnedir --version")
    report = shell_output("#{bin}/ipnedir --offline")
    assert_equal 2, report.scan("disabled (--offline)").length
    assert_match "RX", report
    assert_match "TX", report
  end
end
