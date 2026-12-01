class Stageproof < Formula
  desc "Catch breaking Helm chart upgrades before they hit your cluster"
  homepage "https://github.com/stageproof/stageproof"
  version "0.9.0"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/stageproof/stageproof/releases/download/v0.9.0/stageproof_0.9.0_darwin_arm64.tar.gz"
      sha256 "31e113e4b24690327909c831bb8d1551205d882d08267d05bd72db04384ffa0d"
    else
      url "https://github.com/stageproof/stageproof/releases/download/v0.9.0/stageproof_0.9.0_darwin_amd64.tar.gz"
      sha256 "facdd0712372169b402ea2c42ecc97acbb03ca7576d0f11fbb92ad097467c733"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/stageproof/stageproof/releases/download/v0.9.0/stageproof_0.9.0_linux_arm64.tar.gz"
      sha256 "6e24e0f302376a4896cad9b1d56529bcbe3797888b45b179943105ffeae45767"
    else
      url "https://github.com/stageproof/stageproof/releases/download/v0.9.0/stageproof_0.9.0_linux_amd64.tar.gz"
      sha256 "dcfbe2000f75d92484be475038e6d29c9f74c754dfd7aaf86d2e2c68d7694e42"
    end
  end

  def install
    bin.install "stageproof"
  end

  test do
    assert_match "v0.9.0", shell_output("#{bin}/stageproof version")
  end
end
