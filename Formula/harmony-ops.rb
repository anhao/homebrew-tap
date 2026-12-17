class HarmonyOps < Formula
  desc "CLI and AI Skill for operating HarmonyOS apps on Huawei AppGallery Connect"
  homepage "https://github.com/anhao/harmony-ops"
  version "0.2.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/anhao/harmony-ops/releases/download/v0.2.1/harmony-ops-v0.2.1-darwin-arm64.tar.gz"
      sha256 "9fb63c577b3f977a33402dbe2d795e4ba7ba03c9483d4e315d275326feca3402"
    end
    on_intel do
      url "https://github.com/anhao/harmony-ops/releases/download/v0.2.1/harmony-ops-v0.2.1-darwin-amd64.tar.gz"
      sha256 "b9c6f9e21f0490a45fb7413a90b47aa95162165fee52b23b0b2804cdc5cfdcc9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/anhao/harmony-ops/releases/download/v0.2.1/harmony-ops-v0.2.1-linux-arm64.tar.gz"
      sha256 "b9450659d873ce62e19ad925c8978109b3e2c56a3105b85192f9e43e841ac3df"
    end
    on_intel do
      url "https://github.com/anhao/harmony-ops/releases/download/v0.2.1/harmony-ops-v0.2.1-linux-amd64.tar.gz"
      sha256 "1b0e1375b88804a9854c10e27089fb894464f3a43decfa75d0a2e75a5e6042da"
    end
  end

  def install
    bin.install "harmony-ops"
  end

  def caveats
    <<~EOS
      To install the embedded AI Skill into your agent directories, run:
        harmony-ops skill install

      After future Homebrew upgrades, sync the Skill files with:
        harmony-ops skill sync
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/harmony-ops --version")
  end
end
