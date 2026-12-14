class HarmonyOps < Formula
  desc "CLI and AI Skill for operating HarmonyOS apps on Huawei AppGallery Connect"
  homepage "https://github.com/anhao/harmony-ops"
  version "0.2.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/anhao/harmony-ops/releases/download/v0.2.0/harmony-ops-v0.2.0-darwin-arm64.tar.gz"
      sha256 "c789b62b7c413394510eb8945de6309ed217e73ab4419b2e306197c6b3dea4e5"
    end
    on_intel do
      url "https://github.com/anhao/harmony-ops/releases/download/v0.2.0/harmony-ops-v0.2.0-darwin-amd64.tar.gz"
      sha256 "c1b0709f95515d44766aad9cff9c7a307c9acb4bb056c780945d17ecd287e1d3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/anhao/harmony-ops/releases/download/v0.2.0/harmony-ops-v0.2.0-linux-arm64.tar.gz"
      sha256 "a8e236bcf8c79838f885fb4335cb654542239240aa0583d7f22c389810c1a8ea"
    end
    on_intel do
      url "https://github.com/anhao/harmony-ops/releases/download/v0.2.0/harmony-ops-v0.2.0-linux-amd64.tar.gz"
      sha256 "f0de349e11f73abf33ca6f95b83700de4198478024f1a32a2d85c6d2405b6472"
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
