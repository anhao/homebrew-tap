class HarmonyOps < Formula
  desc "CLI and AI Skill for operating HarmonyOS apps on Huawei AppGallery Connect"
  homepage "https://github.com/anhao/harmony-ops"
  version "0.4.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/anhao/harmony-ops/releases/download/v0.4.0/harmony-ops-v0.4.0-darwin-arm64.tar.gz"
      sha256 "ebc8aebc760a923a546294d65bb7df271c8b23df2392907274a676a2395d6ea0"
    end
    on_intel do
      url "https://github.com/anhao/harmony-ops/releases/download/v0.4.0/harmony-ops-v0.4.0-darwin-amd64.tar.gz"
      sha256 "5c57d260573b3379b8dde69a9c9f7a0652f1f0c0d84a1bcbe95fa841a3301c5a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/anhao/harmony-ops/releases/download/v0.4.0/harmony-ops-v0.4.0-linux-arm64.tar.gz"
      sha256 "f05df044b458b39f21b7936013ace54812704e7d9b185674c55379de3554c1dc"
    end
    on_intel do
      url "https://github.com/anhao/harmony-ops/releases/download/v0.4.0/harmony-ops-v0.4.0-linux-amd64.tar.gz"
      sha256 "1f0f0759a0f5b7816be99e3abdc630bc217ae992fdc0bd8755a7eb984ccdb7e6"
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
