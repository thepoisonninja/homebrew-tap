cask "converterator" do
  version "1.31.0"
  sha256 "aa5dbbaa6e1b350d32cd814c4589d9eb271678e321969c40af749a068956a93b"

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
