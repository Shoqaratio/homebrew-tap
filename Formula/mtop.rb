class Mtop < Formula
  desc "Real-time macOS & Apple Silicon CLI & GUI system monitor"
  homepage "https://github.com/Shoqaratio/mtop"
  url "https://github.com/Shoqaratio/mtop/archive/refs/tags/v1.1.0.tar.gz"
  sha256 "58fa26d3c038efa1f6f3aa258ade704fe011029dbf70972f3916ee1e3279c4cf"
  license "MIT"

  depends_on :macos

  def install
    system "make"
    bin.install "mtop"
  end

  def caveats
    <<~EOS
      mtop runs without sudo for CLI (mtop) or native GUI (mtop --gui) monitoring.
      Manual fan control writes to AppleSMC and requires root privileges:
        sudo #{opt_bin}/mtop
        sudo #{opt_bin}/mtop --gui
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/mtop --version")
    assert_match "CPU Overall:", shell_output("#{bin}/mtop --once")
  end
end
