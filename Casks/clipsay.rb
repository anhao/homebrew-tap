cask "clipsay" do
  arch arm: "arm64", intel: "x64"

  version "0.1.0"
  sha256 arm:   "b049cf764a0538f4f0828d9a91cd139845bf83b27a15dc27b49188bdff0943ea",
         intel: "baaa8c4bc5449b7d788a6682334efa4ce88216f72bfb903de7efc128e07ba0e9"

  url "https://clipsay-downloads.anhao.app/releases/#{version}/video-narrator-#{version}-#{arch}.dmg"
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

  app "剪说.app"
end
