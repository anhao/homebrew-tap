class HarmonyOps < Formula
  desc "CLI and AI Skill for operating HarmonyOS apps on Huawei AppGallery Connect"
  homepage "https://github.com/anhao/harmony-ops"
  version "0.4.4"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/anhao/harmony-ops/releases/download/v0.4.4/harmony-ops-v0.4.4-darwin-arm64.tar.gz"
      sha256 "ff3ef1b03f576abc93efd78d9fd81e3c9102b664c1c1d77021b6b88d837adb6d"
    end
    on_intel do
      url "https://github.com/anhao/harmony-ops/releases/download/v0.4.4/harmony-ops-v0.4.4-darwin-amd64.tar.gz"
      sha256 "a06b2d2e991defc4ed748bae0b76d367a1cb702db6ec31ec8ebfb60f99189545"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/anhao/harmony-ops/releases/download/v0.4.4/harmony-ops-v0.4.4-linux-arm64.tar.gz"
      sha256 "2f98c16ae7878f0822edc1a9037cd54e3ed4076493a14bb113151709b7c8c4f9"
    end
    on_intel do
      url "https://github.com/anhao/harmony-ops/releases/download/v0.4.4/harmony-ops-v0.4.4-linux-amd64.tar.gz"
      sha256 "1069391a7f601d0eb040c8fe3a700bf4fdc859749088cdb87d6f0aaa5daad406"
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
