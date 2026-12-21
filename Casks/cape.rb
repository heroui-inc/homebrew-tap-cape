cask "cape" do
  version "0.3.10"
  sha256 "eb2df3c4bfc7c0e59aaac63f2f5e9cd6c7ac89efcc8b4db4bc0cb83c57bcbcff"

  url "https://cdn.cape.so/mac/Cape-#{version}.zip"
  name "Cape"
  desc "Design canvas for coding agents"
  homepage "https://cape.so/"

  livecheck do
    url "https://cdn.cape.so/mac/latest.json"
    strategy :json do |json|
      json["version"]
    end
  end

  auto_updates true
  depends_on macos: :tahoe

  app "Cape.app"
end
