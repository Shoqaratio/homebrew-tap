class Mtop < Formula
  desc "Real-time macOS & Apple Silicon CLI, GUI & Menu Bar monitor"
  homepage "https://github.com/Shoqaratio/mtop"
  url "https://github.com/Shoqaratio/mtop/archive/refs/tags/v1.2.0.tar.gz"
  sha256 "3a6d3792de076f690137b3045faeac5de4654fe2de4992584b342bf5b33b07cc"
  license "MIT"

  depends_on :macos

  def install
    system "make"
    bin.install "mtop"
  end

  def caveats
    <<~EOS
      mtop runs without sudo for CLI (mtop), GUI (mtop --gui), and Menu Bar (mtop --menubar).
      Manual fan control writes to AppleSMC and requires root privileges:
        sudo #{opt_bin}/mtop
        sudo #{opt_bin}/mtop --gui
        sudo #{opt_bin}/mtop --menubar
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/mtop --version")
    assert_match "CPU Overall:", shell_output("#{bin}/mtop --once")
  end
end
