class HarmonyOps < Formula
  desc "CLI and AI Skill for operating HarmonyOS apps on Huawei AppGallery Connect"
  homepage "https://github.com/anhao/harmony-ops"
  version "0.4.3"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/anhao/harmony-ops/releases/download/v0.4.3/harmony-ops-v0.4.3-darwin-arm64.tar.gz"
      sha256 "16e0518a29e8917139b2adbe9a5780a6a7da8ed3708edc7552a3f2cc4098c7c3"
    end
    on_intel do
      url "https://github.com/anhao/harmony-ops/releases/download/v0.4.3/harmony-ops-v0.4.3-darwin-amd64.tar.gz"
      sha256 "2abdfd8300eb2731cc96d7048aa02d177148d10c12c441ce543cfed69b01abcf"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/anhao/harmony-ops/releases/download/v0.4.3/harmony-ops-v0.4.3-linux-arm64.tar.gz"
      sha256 "5d75da771b9e1e2c156e67941ef210469935523d1763c96c98319a891dda6100"
    end
    on_intel do
      url "https://github.com/anhao/harmony-ops/releases/download/v0.4.3/harmony-ops-v0.4.3-linux-amd64.tar.gz"
      sha256 "4ebffbcce97757c137ea3062c4367359df7ea290539e0db865d568d2bb8d24a1"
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
