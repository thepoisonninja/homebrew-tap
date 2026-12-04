cask "converterator" do
  version "1.31.4"
  sha256 "a8d9a07fb5554e12847a9e6cf69e6434437174077c79249efe02de161080bb5e"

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
