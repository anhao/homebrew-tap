class HarmonyOps < Formula
  desc "CLI and AI Skill for operating HarmonyOS apps on Huawei AppGallery Connect"
  homepage "https://github.com/anhao/harmony-ops"
  version "0.4.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/anhao/harmony-ops/releases/download/v0.4.0/harmony-ops-v0.4.0-darwin-arm64.tar.gz"
      sha256 "8c9e04c8420a0d57b5e0a44935ca25e3063389b978031f58c595628ae468d9c3"
    end
    on_intel do
      url "https://github.com/anhao/harmony-ops/releases/download/v0.4.0/harmony-ops-v0.4.0-darwin-amd64.tar.gz"
      sha256 "f081b871c3e5e533e595c560d6df4c92991e1735831efb095bdbcf1ebaad8571"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/anhao/harmony-ops/releases/download/v0.4.0/harmony-ops-v0.4.0-linux-arm64.tar.gz"
      sha256 "4c47a584b0b482acb76a24cdf5c8f16dea0a72a39c2cbb8c3952bb92775129c5"
    end
    on_intel do
      url "https://github.com/anhao/harmony-ops/releases/download/v0.4.0/harmony-ops-v0.4.0-linux-amd64.tar.gz"
      sha256 "cd86edce79227746a8bd18281ef697888826aa7441d3d4525f65f5ac46bd9aa8"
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
