cask "cape" do
  version "0.2.1"
  sha256 "3f19b1f3defaa4907a0ed13beedc589baaa6a635ebb220f9f626e0d1ec391445"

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
