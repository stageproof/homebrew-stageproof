class Stageproof < Formula
  desc "Catch breaking Helm chart upgrades before they hit your cluster"
  homepage "https://github.com/stageproof/stageproof"
  version "0.8.0"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/stageproof/stageproof/releases/download/v0.8.0/stageproof_0.8.0_darwin_arm64.tar.gz"
      sha256 "966c62d4540565d9cd4bf65709e5212d77fb0321e8bd7cb4b7b174641d6d1dff"
    else
      url "https://github.com/stageproof/stageproof/releases/download/v0.8.0/stageproof_0.8.0_darwin_amd64.tar.gz"
      sha256 "3968374f9f22953d12cc62864110b7f83fdc421dcae94ebad72458994f133894"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/stageproof/stageproof/releases/download/v0.8.0/stageproof_0.8.0_linux_arm64.tar.gz"
      sha256 "5c03dec47b822317fde12d4faaeda63848543758ad34fc77e36a16c8806055cf"
    else
      url "https://github.com/stageproof/stageproof/releases/download/v0.8.0/stageproof_0.8.0_linux_amd64.tar.gz"
      sha256 "480a2011e3644d47e3e3908a75994c91bd63ee864e04e4bcca2c279eee97fe2f"
    end
  end

  def install
    bin.install "stageproof"
  end

  test do
    assert_match "v0.8.0", shell_output("#{bin}/stageproof version")
  end
end
