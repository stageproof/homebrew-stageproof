class Stageproof < Formula
  desc "Catch breaking Helm chart upgrades before they hit your cluster"
  homepage "https://github.com/stageproof/stageproof"
  version "0.7.0"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/stageproof/stageproof/releases/download/v0.7.0/stageproof_0.7.0_darwin_arm64.tar.gz"
      sha256 "e64fd676eed8ebea6d4df2d953e89312614619d794b5a27ba5a4dca59c37660c"
    else
      url "https://github.com/stageproof/stageproof/releases/download/v0.7.0/stageproof_0.7.0_darwin_amd64.tar.gz"
      sha256 "d533691607bb6a6b67c67e0c9b66d7212eb5f53187456a0e90f84362288b0122"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/stageproof/stageproof/releases/download/v0.7.0/stageproof_0.7.0_linux_arm64.tar.gz"
      sha256 "fe9a659e5d2fc4dcf9c963ca5a79872d5bf6314b4de9f6794a97a073fc5b86b3"
    else
      url "https://github.com/stageproof/stageproof/releases/download/v0.7.0/stageproof_0.7.0_linux_amd64.tar.gz"
      sha256 "21a48acf9416a856243128818849afb76f8b52d8fd3451e946e40522b9560a66"
    end
  end

  def install
    bin.install "stageproof"
  end

  test do
    assert_match "v0.7.0", shell_output("#{bin}/stageproof version")
  end
end
