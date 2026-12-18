class HarmonyOps < Formula
  desc "CLI and AI Skill for operating HarmonyOS apps on Huawei AppGallery Connect"
  homepage "https://github.com/anhao/harmony-ops"
  version "0.3.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/anhao/harmony-ops/releases/download/v0.3.1/harmony-ops-v0.3.1-darwin-arm64.tar.gz"
      sha256 "8eee311f58ceb301b401546b3288b26947517fba12b0acfd8ee9d1f265fb00c4"
    end
    on_intel do
      url "https://github.com/anhao/harmony-ops/releases/download/v0.3.1/harmony-ops-v0.3.1-darwin-amd64.tar.gz"
      sha256 "c3deda1c1ba92172c378b6067d9af4037149b34ea82b406bdd64e49f2b6e3129"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/anhao/harmony-ops/releases/download/v0.3.1/harmony-ops-v0.3.1-linux-arm64.tar.gz"
      sha256 "a0666dcb1d55e863447d81111d9239bfc5369bc4405caf6950625656874bcaf5"
    end
    on_intel do
      url "https://github.com/anhao/harmony-ops/releases/download/v0.3.1/harmony-ops-v0.3.1-linux-amd64.tar.gz"
      sha256 "5d896c4925761e8abee4a36432031439522d66a3bf31d82febe6c662ee1e87eb"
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
