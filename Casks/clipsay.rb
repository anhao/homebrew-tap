cask "clipsay" do
  arch arm: "arm64", intel: "x64"

  version "0.2.1"
  sha256 arm:   "0ba8ce92a5d6cb58fe3b97b54ee3ca395539d627ca8949c50fcedfed6d4e6b6f",
         intel: "69ccf5851de2c141bbb8de44403fc2a8540fb391b6ae0d18aa0a4a0cda8b9b44"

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
