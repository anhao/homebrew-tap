class HarmonyOps < Formula
  desc "CLI and AI Skill for operating HarmonyOS apps on Huawei AppGallery Connect"
  homepage "https://github.com/anhao/harmony-ops"
  version "0.4.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/anhao/harmony-ops/releases/download/v0.4.1/harmony-ops-v0.4.1-darwin-arm64.tar.gz"
      sha256 "a529c9ecaf05a49afd682120b735ddf88c1950275d8b9807d598d8cee8438a4a"
    end
    on_intel do
      url "https://github.com/anhao/harmony-ops/releases/download/v0.4.1/harmony-ops-v0.4.1-darwin-amd64.tar.gz"
      sha256 "e33d7f86604d92e8199f6d11ddbc5eeaff0321c105a0ec855f8717ef2f050dcf"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/anhao/harmony-ops/releases/download/v0.4.1/harmony-ops-v0.4.1-linux-arm64.tar.gz"
      sha256 "e9dfc85606002ba96e76749a85fa5c2d0685ff59c0cc24bd98d670aae726a4ab"
    end
    on_intel do
      url "https://github.com/anhao/harmony-ops/releases/download/v0.4.1/harmony-ops-v0.4.1-linux-amd64.tar.gz"
      sha256 "3dd40ce1843950c88f4558773cc79863a7fbc88f36861f6162ce2b07e8447f36"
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
