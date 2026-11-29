class Stageproof < Formula
  desc "Catch breaking Helm chart upgrades before they hit your cluster"
  homepage "https://github.com/stageproof/stageproof"
  version "0.6.0"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/stageproof/stageproof/releases/download/v0.6.0/stageproof_0.6.0_darwin_arm64.tar.gz"
      sha256 "450c360db92c58b4969ab7f071d4ee9a9aa42c21701999798c25ee5c0b8f72ca"
    else
      url "https://github.com/stageproof/stageproof/releases/download/v0.6.0/stageproof_0.6.0_darwin_amd64.tar.gz"
      sha256 "bb63f9dba180da9d7a7c951e4365aa6aef239ba6c7025c5fae222dc89add15ae"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/stageproof/stageproof/releases/download/v0.6.0/stageproof_0.6.0_linux_arm64.tar.gz"
      sha256 "65581e3ab67d1516a3425a74fa1f8aba4090532aedcc1c1371c92fa4933aa513"
    else
      url "https://github.com/stageproof/stageproof/releases/download/v0.6.0/stageproof_0.6.0_linux_amd64.tar.gz"
      sha256 "b034b7532d727e1bcc7dcd7facc6c7fd0d2e8f71588d86bc9428dc8f1c4a6254"
    end
  end

  def install
    bin.install "stageproof"
  end

  test do
    assert_match "v0.6.0", shell_output("#{bin}/stageproof version")
  end
end
