cask "clipsay" do
  arch arm: "arm64", intel: "x64"

  version "0.1.1"
  sha256 arm:   "0c462d31d1343143429b3a36e3af3e6786383a4a793f146b1a3a03745ab436f1",
         intel: "bfaa382a5a9af0e9b031a3e8f7a81733cc123cc47f70584c1f561f30f16f957a"

  url "https://clipsay-downloads.anhao.app/releases/#{version}/clipsay-#{version}-#{arch}.dmg"
  name "ClipSay"
  name "剪说"
  desc "AI-powered video commentary editor"
  homepage "https://clipsay.anhao.app/"

  livecheck do
    url "https://clipsay-downloads.anhao.app/stable.json"
    strategy :json do |json|
      json["version"]
    end
  end

  depends_on macos: :ventura

  app "ClipSay.app"
end
