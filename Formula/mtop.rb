class Mtop < Formula
  desc "Real-time macOS & Apple Silicon CLI system monitor"
  homepage "https://github.com/Shoqaratio/mtop"
  url "https://github.com/Shoqaratio/mtop/archive/refs/tags/v1.0.0.tar.gz"
  sha256 "2968fc06402d27edd7d1cbf848f9cfe8a83738085aaf347bb74ce14cce3fa66b"
  license "MIT"

  depends_on :macos

  def install
    system "make"
    bin.install "mtop"
  end

  def caveats
    <<~EOS
      mtop runs without sudo for monitoring CPU, frequencies, GPU, temperatures, power, and processes.
      Manual fan control writes to AppleSMC and requires root privileges:
        sudo #{opt_bin}/mtop
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/mtop --version")
    assert_match "CPU Overall:", shell_output("#{bin}/mtop --once")
  end
end
