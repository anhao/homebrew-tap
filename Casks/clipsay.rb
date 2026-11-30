cask "clipsay" do
  arch arm: "arm64", intel: "x64"

  version "0.2.0"
  sha256 arm:   "c4eaec49db4e65bd7015648a9ee4dc9fb0e9502c4919cc4e62046527c4dffd7f",
         intel: "ef0cf2f5e984e97383d9cf979cfb987b67b227ea104d02ab5048e2e48dc4d388"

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
