class HarmonyOps < Formula
  desc "CLI and AI Skill for operating HarmonyOS apps on Huawei AppGallery Connect"
  homepage "https://github.com/anhao/harmony-ops"
  version "0.4.2"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/anhao/harmony-ops/releases/download/v0.4.2/harmony-ops-v0.4.2-darwin-arm64.tar.gz"
      sha256 "91d737adad839c4f71e8491069c99b2dc6e9c819781b914658b709a152b4cc21"
    end
    on_intel do
      url "https://github.com/anhao/harmony-ops/releases/download/v0.4.2/harmony-ops-v0.4.2-darwin-amd64.tar.gz"
      sha256 "42c5ebec07028a83bd943b400162906203749a64582422587070625470c14b57"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/anhao/harmony-ops/releases/download/v0.4.2/harmony-ops-v0.4.2-linux-arm64.tar.gz"
      sha256 "bdf799297f4eadc1b7eab85939a1d28642d79043f51592d87cd5e939fa1e1a56"
    end
    on_intel do
      url "https://github.com/anhao/harmony-ops/releases/download/v0.4.2/harmony-ops-v0.4.2-linux-amd64.tar.gz"
      sha256 "c1190a5313e33e841b206a464357c544ff15626a574ead51f72e99de18f4eba7"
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
