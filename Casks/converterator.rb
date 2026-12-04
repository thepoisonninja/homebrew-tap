cask "converterator" do
  version "1.31.3"
  sha256 "79e1dc95ec88bad7f3b49458249a82e6a65832d2c64aae1d3dca8d8c71b7a885"

  url "https://github.com/thepoisonninja/Converterator/releases/download/v#{version}/Converterator.zip"
  name "Converterator"
  desc "Converts disc images to CHD or PBP, with Redump checks and translation patches"
  homepage "https://github.com/thepoisonninja/Converterator"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :sonoma

  app "Converterator.app"
  binary "#{appdir}/Converterator.app/Contents/MacOS/converterator-cli", target: "converterator"

  zap trash: [
    "~/Library/Application Support/Converterator",
    "~/Library/Preferences/local.converterator.plist",
  ]
end
