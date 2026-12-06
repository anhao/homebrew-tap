class HarmonyOps < Formula
  desc "CLI and AI Skill for operating HarmonyOS apps on Huawei AppGallery Connect"
  homepage "https://github.com/anhao/harmony-ops"
  version "0.1.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/anhao/harmony-ops/releases/download/v0.1.0/harmony-ops-v0.1.0-darwin-arm64.tar.gz"
      sha256 "dada52a128c1655e09ed60617201314fda3330e4b95ed32b4abe0bf606e9d39f"
    end
    on_intel do
      url "https://github.com/anhao/harmony-ops/releases/download/v0.1.0/harmony-ops-v0.1.0-darwin-amd64.tar.gz"
      sha256 "03fe2d771175cbfc1c52cff1c9ebdfe6a673862d727b60b40df0e778280c133f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/anhao/harmony-ops/releases/download/v0.1.0/harmony-ops-v0.1.0-linux-arm64.tar.gz"
      sha256 "2bfc3a848503e0932799c8fa5d93a07ac4c328914d0b49130ca5279efa78b218"
    end
    on_intel do
      url "https://github.com/anhao/harmony-ops/releases/download/v0.1.0/harmony-ops-v0.1.0-linux-amd64.tar.gz"
      sha256 "60b336982e5452fc5c07c5bf67e109a58444f6471b4514f98906c3c206cc3bc2"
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
