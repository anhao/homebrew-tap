class HarmonyOps < Formula
  desc "CLI and AI Skill for operating HarmonyOS apps on Huawei AppGallery Connect"
  homepage "https://github.com/anhao/harmony-ops"
  version "0.3.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/anhao/harmony-ops/releases/download/v0.3.0/harmony-ops-v0.3.0-darwin-arm64.tar.gz"
      sha256 "5a7dbb9f7c2315ad730a4d5a3fd48b9b923a2823dd94f1fc77216fc32e5d2f30"
    end
    on_intel do
      url "https://github.com/anhao/harmony-ops/releases/download/v0.3.0/harmony-ops-v0.3.0-darwin-amd64.tar.gz"
      sha256 "c3e483b607c23cd779a6baa0bcbcaf095f28ef1a91834f01d4b9f8dfcc5587e5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/anhao/harmony-ops/releases/download/v0.3.0/harmony-ops-v0.3.0-linux-arm64.tar.gz"
      sha256 "8fce0e6aaa5333da8e42a330e6a4009295ed836857919e362099debf1b72e828"
    end
    on_intel do
      url "https://github.com/anhao/harmony-ops/releases/download/v0.3.0/harmony-ops-v0.3.0-linux-amd64.tar.gz"
      sha256 "969ffc3f554faba5d3606f3009705ae307dd13e3cbd323177a32248a0f81881a"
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
