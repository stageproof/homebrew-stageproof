class Stageproof < Formula
  desc "Catch breaking Helm chart upgrades before they hit your cluster"
  homepage "https://github.com/stageproof/stageproof"
  version "0.6.1"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/stageproof/stageproof/releases/download/v0.6.1/stageproof_0.6.1_darwin_arm64.tar.gz"
      sha256 "00929948af0d2d5181923039804c83a47987f9dca0fc3407905d5f71ceb1c6fc"
    else
      url "https://github.com/stageproof/stageproof/releases/download/v0.6.1/stageproof_0.6.1_darwin_amd64.tar.gz"
      sha256 "25ad587937a7df20092f48965104a76deaa36b67865847622e60e1ff7e2389f8"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/stageproof/stageproof/releases/download/v0.6.1/stageproof_0.6.1_linux_arm64.tar.gz"
      sha256 "e9694443377968f128070cb464d74e4e16edc0bad9ea46850eef15e1e846e558"
    else
      url "https://github.com/stageproof/stageproof/releases/download/v0.6.1/stageproof_0.6.1_linux_amd64.tar.gz"
      sha256 "a48331435bcc0158023a2e76972200741dfe3cee22e4fa71b87ea9a4eb43a99f"
    end
  end

  def install
    bin.install "stageproof"
  end

  test do
    assert_match "v0.6.1", shell_output("#{bin}/stageproof version")
  end
end
